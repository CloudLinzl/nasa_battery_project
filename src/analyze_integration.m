function result = analyze_integration(battery, paths)
cycle_full = select_representative_discharge(battery);
[cycle, segment_info] = extract_main_discharge_segment(cycle_full);
t = cycle.time(:);
current = abs(cycle.current(:));
voltage = cycle.voltage(:);
power = voltage .* current;

t_dense = linspace(t(1), t(end), 5000);
current_fun = @(xq) interp1(t, current, xq, 'pchip');
power_fun = @(xq) interp1(t, power, xq, 'pchip');

capacity_ref = composite_trapezoid(t_dense, current_fun(t_dense)) / 3600;
energy_ref = composite_trapezoid(t_dense, power_fun(t_dense)) / 3600;

n_intervals_list = [16; 32; 64; 128; 256];
table_rows = [];

for i = 1:numel(n_intervals_list)
    n = n_intervals_list(i);
    x = linspace(t(1), t(end), n + 1)';
    i_vals = current_fun(x);
    p_vals = power_fun(x);

    cap_trap = composite_trapezoid(x, i_vals) / 3600;
    cap_simp = composite_simpson(x, i_vals) / 3600;
    cap_romb = romberg_integral(current_fun, t(1), t(end), min(9, floor(log2(n)) + 1)) / 3600;

    eng_trap = composite_trapezoid(x, p_vals) / 3600;
    eng_simp = composite_simpson(x, p_vals) / 3600;
    eng_romb = romberg_integral(power_fun, t(1), t(end), min(9, floor(log2(n)) + 1)) / 3600;

    table_rows = [table_rows; ... %#ok<AGROW>
        {n, 'Capacity', 'Trapezoid', cap_trap, abs(cap_trap - capacity_ref)}; ...
        {n, 'Capacity', 'Simpson', cap_simp, abs(cap_simp - capacity_ref)}; ...
        {n, 'Capacity', 'Romberg', cap_romb, abs(cap_romb - capacity_ref)}; ...
        {n, 'Energy', 'Trapezoid', eng_trap, abs(eng_trap - energy_ref)}; ...
        {n, 'Energy', 'Simpson', eng_simp, abs(eng_simp - energy_ref)}; ...
        {n, 'Energy', 'Romberg', eng_romb, abs(eng_romb - energy_ref)}];
end

metric_table = cell2table(table_rows, ...
    'VariableNames', {'n_intervals', 'quantity', 'method', 'value', 'abs_error'});
writetable(metric_table, fullfile(paths.tables_dir, 'integration_metrics.csv'));

fig = figure('Visible', 'off', 'Color', 'w');
quantities = {'Capacity', 'Energy'};
for q = 1:2
    subplot(1, 2, q);
    hold on;
    for method = ["Trapezoid", "Simpson", "Romberg"]
        mask = strcmp(metric_table.quantity, quantities{q}) & strcmp(metric_table.method, method);
        loglog(metric_table.n_intervals(mask), metric_table.abs_error(mask), '-o', 'LineWidth', 1.4);
    end
    grid on;
    xlabel('区间数');
    ylabel('绝对误差');
    title(sprintf('%s 数值积分误差', quantities{q}));
    legend('Trapezoid', 'Simpson', 'Romberg', 'Location', 'best');
end
saveas(fig, fullfile(paths.figures_dir, 'integration_error_comparison.png'));
close(fig);

result.reference.capacity = capacity_ref;
result.reference.energy = energy_ref;
result.recorded_capacity = cycle.capacity;
result.metric_table = metric_table;
result.cycle_full = cycle_full;
result.cycle = cycle;
result.segment_info = segment_info;
end
