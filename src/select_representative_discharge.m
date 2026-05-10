function cycle = select_representative_discharge(battery)
cycles = battery.discharge_cycles;
if isempty(cycles)
    error('电池 %s 没有可用的放电循环。', battery.name);
end

valid_lengths = arrayfun(@(c) numel(c.time), cycles);
valid_cap = arrayfun(@(c) c.capacity, cycles);
valid_mask = valid_lengths >= 50;

if any(valid_mask & isfinite(valid_cap))
    target_capacity = median(valid_cap(valid_mask & isfinite(valid_cap)));
    score = abs(valid_cap - target_capacity);
    score(~valid_mask | ~isfinite(score)) = inf;
    [~, idx] = min(score);
else
    [~, idx] = max(valid_lengths);
end

cycle = cycles(idx);
end
