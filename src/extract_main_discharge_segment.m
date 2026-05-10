function [segment, info] = extract_main_discharge_segment(cycle)
t = cycle.time(:);
current = cycle.current(:);
voltage = cycle.voltage(:);
temperature = cycle.temperature(:);

n = min([numel(t), numel(current), numel(voltage), numel(temperature)]);
t = t(1:n);
current = current(1:n);
voltage = voltage(1:n);
temperature = temperature(1:n);

mask = isfinite(t) & isfinite(current) & isfinite(voltage) & isfinite(temperature);
t = t(mask);
current = current(mask);
voltage = voltage(mask);
temperature = temperature(mask);

active_threshold = max(0.1, 0.2 * max(abs(current)));
active_mask = current <= -active_threshold;
if ~any(active_mask)
    active_mask = abs(current) >= active_threshold;
end

[start_idx, end_idx] = longest_true_run(active_mask);
if isnan(start_idx) || isnan(end_idx)
    start_idx = 1;
    end_idx = numel(t);
else
    while start_idx > 1 && abs(current(start_idx - 1)) > 0.02
        start_idx = start_idx - 1;
    end
    while end_idx < numel(t) && abs(current(end_idx + 1)) > 0.02
        end_idx = end_idx + 1;
    end
end

segment = cycle;
segment.time = t(start_idx:end_idx);
segment.current = current(start_idx:end_idx);
segment.voltage = voltage(start_idx:end_idx);
segment.temperature = temperature(start_idx:end_idx);
segment.segment_start_index = start_idx;
segment.segment_end_index = end_idx;

info.original_length = numel(t);
info.segment_length = numel(segment.time);
info.active_threshold = active_threshold;
info.start_time = segment.time(1);
info.end_time = segment.time(end);
info.start_index = start_idx;
info.end_index = end_idx;
info.original_start_time = t(1);
info.original_end_time = t(end);
info.original_duration = t(end) - t(1);
info.segment_duration = segment.time(end) - segment.time(1);
end

function [start_idx, end_idx] = longest_true_run(mask)
mask = mask(:);
edges = diff([false; mask; false]);
starts = find(edges == 1);
ends = find(edges == -1) - 1;

if isempty(starts)
    start_idx = NaN;
    end_idx = NaN;
    return;
end

[~, idx] = max(ends - starts + 1);
start_idx = starts(idx);
end_idx = ends(idx);
end
