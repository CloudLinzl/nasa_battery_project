function battery = load_nasa_battery(mat_file)
raw = load(mat_file);
vars = fieldnames(raw);
if isempty(vars)
    error('文件 %s 中没有可读变量。', mat_file);
end

root_struct = raw.(vars{1});
if isstruct(root_struct) && isfield(root_struct, 'cycle')
    entry = root_struct;
else
    error('文件 %s 的结构不符合 NASA 电池数据预期。', mat_file);
end

battery.name = battery_name_from_path(mat_file);
battery.source_file = char(string(mat_file));
battery.raw = entry;
battery.discharge_cycles = parse_discharge_cycles(entry);
battery.capacity_curve = build_capacity_curve(battery.discharge_cycles);
end

function name = entryname_from_file(mat_file)
[~, name, ext] = fileparts(mat_file);
name = [name, ext];
end

function name = battery_name_from_path(mat_file)
[~, name] = fileparts(char(string(mat_file)));
end

function discharge_cycles = parse_discharge_cycles(entry)
cycles = entry.cycle;
discharge_cycles = struct( ...
    'cycle_number', {}, ...
    'ambient_temperature', {}, ...
    'capacity', {}, ...
    'time', {}, ...
    'voltage', {}, ...
    'current', {}, ...
    'temperature', {}, ...
    'raw_type', {});

out_idx = 0;
for i = 1:numel(cycles)
    this_cycle = cycles(i);
    if ~isfield(this_cycle, 'type') || ~strcmpi(string(this_cycle.type), "discharge")
        continue;
    end
    if ~isfield(this_cycle, 'data')
        continue;
    end

    data = this_cycle.data;
    time = get_numeric_field(data, {'Time', 'time'});
    voltage = get_numeric_field(data, {'Voltage_measured', 'Voltage_load', 'voltage'});
    current = get_numeric_field(data, {'Current_measured', 'Current_load', 'current'});
    temperature = get_numeric_field(data, {'Temperature_measured', 'temperature'});
    capacity = get_scalar_field(data, {'Capacity', 'capacity'});

    [time, voltage, current, temperature] = sanitize_trace(time, voltage, current, temperature);
    if numel(time) < 10
        continue;
    end

    out_idx = out_idx + 1;
    discharge_cycles(out_idx).cycle_number = out_idx; %#ok<AGROW>
    discharge_cycles(out_idx).ambient_temperature = get_scalar_field(this_cycle, {'ambient_temperature'}, NaN);
    discharge_cycles(out_idx).capacity = capacity;
    discharge_cycles(out_idx).time = time;
    discharge_cycles(out_idx).voltage = voltage;
    discharge_cycles(out_idx).current = current;
    discharge_cycles(out_idx).temperature = temperature;
    discharge_cycles(out_idx).raw_type = string(this_cycle.type);
end
end

function tbl = build_capacity_curve(discharge_cycles)
n = numel(discharge_cycles);
cycle_index = (1:n)';
capacity = nan(n, 1);
ambient_temperature = nan(n, 1);

for i = 1:n
    capacity(i) = discharge_cycles(i).capacity;
    ambient_temperature(i) = discharge_cycles(i).ambient_temperature;
end

tbl = table(cycle_index, capacity, ambient_temperature, ...
    'VariableNames', {'cycle_index', 'capacity', 'ambient_temperature'});
tbl = tbl(~all(ismissing(tbl), 2), :);
end

function [time, voltage, current, temperature] = sanitize_trace(time, voltage, current, temperature)
time = time(:);
voltage = voltage(:);
current = current(:);
temperature = temperature(:);

min_len = min([numel(time), numel(voltage), numel(current), numel(temperature)]);
time = time(1:min_len);
voltage = voltage(1:min_len);
current = current(1:min_len);
temperature = temperature(1:min_len);

mask = isfinite(time) & isfinite(voltage) & isfinite(current) & isfinite(temperature);
time = time(mask);
voltage = voltage(mask);
current = current(mask);
temperature = temperature(mask);

[time, unique_idx] = unique(time, 'stable');
voltage = voltage(unique_idx);
current = current(unique_idx);
temperature = temperature(unique_idx);
end

function value = get_numeric_field(s, names)
value = [];
for i = 1:numel(names)
    if isfield(s, names{i})
        value = s.(names{i});
        return;
    end
end
end

function value = get_scalar_field(s, names, default_value)
if nargin < 3
    default_value = NaN;
end
value = default_value;
for i = 1:numel(names)
    if isfield(s, names{i})
        raw_value = s.(names{i});
        if isnumeric(raw_value) && ~isempty(raw_value)
            value = raw_value(1);
        end
        return;
    end
end
end
