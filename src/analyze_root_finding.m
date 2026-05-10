function result = analyze_root_finding(battery, interpolation_result, fit_result, paths)
cycle = interpolation_result.cycle;
t_nodes = interpolation_result.time_nodes;
v_nodes = interpolation_result.voltage_nodes;
Mv = interpolation_result.cubic_spline_voltage.M;

cutoff_voltage = 2.8;
if cutoff_voltage <= min(v_nodes) || cutoff_voltage >= max(v_nodes)
    cutoff_voltage = min(v_nodes) + 0.1 * (max(v_nodes) - min(v_nodes));
end

voltage_fun = @(xq) cubic_spline_eval(t_nodes, v_nodes, Mv, xq) - cutoff_voltage;
voltage_dfun = @(xq) numerical_derivative(voltage_fun, xq);
voltage_interval = find_bracketing_interval(t_nodes, voltage_fun);

voltage_roots = run_root_methods(voltage_fun, voltage_dfun, voltage_interval);

models = fit_result.metric_table;
[~, best_idx] = min(fillmissing(models.test_rmse, 'constant', inf));
best_model_name = string(models.model(best_idx));
cycle_fun_struct = build_capacity_root_function(best_model_name, fit_result, fit_result.eol_threshold);

if isnan(fit_result.actual_eol_cycle)
    interval = [fit_result.curve.cycle_index(1), fit_result.curve.cycle_index(end) * 1.2];
else
    interval = [fit_result.curve.cycle_index(1), max(fit_result.actual_eol_cycle * 1.3, fit_result.curve.cycle_index(end))];
end

cap_interval = find_bracketing_interval(linspace(interval(1), interval(2), 300), cycle_fun_struct.fun);
if any(isnan(cap_interval))
    cap_interval = [fit_result.curve.cycle_index(1), interval(2)];
end
capacity_roots = run_root_methods(cycle_fun_struct.fun, cycle_fun_struct.dfun, cap_interval);

table_rows = [ ...
    {'VoltageCutoff', 'Bisection', voltage_roots.bisection.root, voltage_roots.bisection.iterations, voltage_roots.bisection.value}; ...
    {'VoltageCutoff', 'Newton', voltage_roots.newton.root, voltage_roots.newton.iterations, voltage_roots.newton.value}; ...
    {'VoltageCutoff', 'Secant', voltage_roots.secant.root, voltage_roots.secant.iterations, voltage_roots.secant.value}; ...
    {'CapacityEOL', 'Bisection', capacity_roots.bisection.root, capacity_roots.bisection.iterations, capacity_roots.bisection.value}; ...
    {'CapacityEOL', 'Newton', capacity_roots.newton.root, capacity_roots.newton.iterations, capacity_roots.newton.value}; ...
    {'CapacityEOL', 'Secant', capacity_roots.secant.root, capacity_roots.secant.iterations, capacity_roots.secant.value}];

metric_table = cell2table(table_rows, ...
    'VariableNames', {'target', 'method', 'root', 'iterations', 'function_value'});
writetable(metric_table, fullfile(paths.tables_dir, 'root_finding_metrics.csv'));

result.cutoff_voltage = cutoff_voltage;
result.best_model_name = best_model_name;
result.metric_table = metric_table;
result.voltage_roots = voltage_roots;
result.capacity_roots = capacity_roots;
result.capacity_root_function = cycle_fun_struct;
end

function roots_result = run_root_methods(fun, dfun, interval)
a = interval(1);
b = interval(2);
x0 = (a + b) / 2;
roots_result.bisection = safe_root_call(@() bisection_method(fun, a, b, 1e-6, 100));
roots_result.newton = safe_root_call(@() newton_method(fun, dfun, x0, 1e-6, 100));
roots_result.secant = safe_root_call(@() secant_method(fun, a, b, 1e-6, 100));
end

function interval = find_bracketing_interval(x_samples, fun)
fx = arrayfun(fun, x_samples);
interval = [NaN, NaN];
for i = 1:numel(x_samples) - 1
    if fx(i) == 0
        interval = [x_samples(i), x_samples(i)];
        return;
    end
    if fx(i) * fx(i + 1) < 0
        interval = [x_samples(i), x_samples(i + 1)];
        return;
    end
end
end

function dfx = numerical_derivative(fun, x)
h = 1e-4 * max(1, abs(x));
dfx = (fun(x + h) - fun(x - h)) / (2 * h);
end

function root_fun = build_capacity_root_function(model_name, fit_result, threshold)
fit = fit_result.fit_summary.(char(model_name));

switch string(fit.formula)
    case "poly"
        coef = fit.coef;
        dcoef = polyder(coef);
        root_fun.fun = @(x) polyval(coef, x) - threshold;
        root_fun.dfun = @(x) polyval(dcoef, x);
    case "exponential"
        a = fit.a;
        b = fit.b;
        root_fun.fun = @(x) a * exp(b * x) - threshold;
        root_fun.dfun = @(x) a * b * exp(b * x);
    case "logarithmic"
        a = fit.a;
        b = fit.b;
        root_fun.fun = @(x) a + b * log(x) - threshold;
        root_fun.dfun = @(x) b ./ x;
    case "reciprocal"
        a = fit.a;
        b = fit.b;
        root_fun.fun = @(x) a + b ./ x - threshold;
        root_fun.dfun = @(x) -b ./ (x .^ 2);
    otherwise
        a = fit.a;
        b = fit.b;
        root_fun.fun = @(x) a * (x .^ b) - threshold;
        root_fun.dfun = @(x) a * b * (x .^ (b - 1));
end
end

function result = safe_root_call(fun_handle)
try
    result = fun_handle();
catch
    result.root = NaN;
    result.iterations = NaN;
    result.value = NaN;
end
end
