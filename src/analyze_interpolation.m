function result = analyze_interpolation(battery, paths)
cycle_full = select_representative_discharge(battery);
[cycle, segment_info] = extract_main_discharge_segment(cycle_full);
t_full = cycle_full.time(:);
v_full = cycle_full.voltage(:);
i_full = cycle_full.current(:);
t = cycle.time(:);
v = cycle.voltage(:);
temp = cycle.temperature(:);

fig_seg = figure('Visible', 'off', 'Color', 'w');
subplot(2, 1, 1);
plot(t_full, v_full, 'Color', [0.55 0.55 0.55], 'LineWidth', 1.2); hold on;
mask_segment = false(size(t_full));
seg_start = max(1, cycle.segment_start_index);
seg_end = min(numel(t_full), cycle.segment_end_index);
mask_segment(seg_start:seg_end) = true;
plot(t_full(mask_segment), v_full(mask_segment), 'r-', 'LineWidth', 1.8);
grid on;
xlabel('Time');
ylabel('Voltage (V)');
title(sprintf('%s 完整 discharge 记录与主放电区间', battery.name));
legend('完整记录', '主放电区间', 'Location', 'best');

subplot(2, 1, 2);
plot(t_full, i_full, 'Color', [0.55 0.55 0.55], 'LineWidth', 1.2); hold on;
plot(t_full(mask_segment), i_full(mask_segment), 'b-', 'LineWidth', 1.8);
yline(-segment_info.active_threshold, '--k', '负电流阈值', 'LineWidth', 1.0);
grid on;
xlabel('Time');
ylabel('Current (A)');
title('电流分段判据示意');
legend('完整记录', '主放电区间', '阈值参考', 'Location', 'best');
saveas(fig_seg, fullfile(paths.figures_dir, 'discharge_segmentation_overview.png'));
close(fig_seg);

node_count = min(12, max(8, floor(numel(t) / 25)));
[t_nodes, v_nodes] = sample_trace_nodes(t, v, node_count);
[~, temp_nodes] = sample_trace_nodes(t, temp, node_count);

methods = {'Lagrange', 'Newton', 'PiecewiseLinear', 'CubicSpline'};
method_labels = {'Lagrange', 'Newton', '分段线性', '三次样条'};
voltage_pred = struct();
temp_pred = struct();
metric_rows = [];

for i = 1:numel(methods)
    switch methods{i}
        case 'Lagrange'
            dd_v = [];
            dd_temp = [];
            voltage_pred.(methods{i}) = lagrange_eval(t_nodes, v_nodes, t);
            temp_pred.(methods{i}) = lagrange_eval(t_nodes, temp_nodes, t);
        case 'Newton'
            dd_v = newton_divided_diff(t_nodes, v_nodes);
            dd_temp = newton_divided_diff(t_nodes, temp_nodes);
            voltage_pred.(methods{i}) = newton_eval(t_nodes, dd_v, t);
            temp_pred.(methods{i}) = newton_eval(t_nodes, dd_temp, t);
        case 'PiecewiseLinear'
            dd_v = [];
            dd_temp = [];
            voltage_pred.(methods{i}) = pw_linear_eval(t_nodes, v_nodes, t);
            temp_pred.(methods{i}) = pw_linear_eval(t_nodes, temp_nodes, t);
        case 'CubicSpline'
            Mv = cubic_spline_second_derivatives(t_nodes, v_nodes);
            Mt = cubic_spline_second_derivatives(t_nodes, temp_nodes);
            voltage_pred.(methods{i}) = cubic_spline_eval(t_nodes, v_nodes, Mv, t);
            temp_pred.(methods{i}) = cubic_spline_eval(t_nodes, temp_nodes, Mt, t);
            dd_v = Mv;
            dd_temp = Mt;
    end

    m_v = compute_error_metrics(v, voltage_pred.(methods{i}));
    m_t = compute_error_metrics(temp, temp_pred.(methods{i}));
    metric_rows = [metric_rows; {methods{i}, 'Voltage', m_v.mae, m_v.rmse, m_v.max_abs}; ... %#ok<AGROW>
        {methods{i}, 'Temperature', m_t.mae, m_t.rmse, m_t.max_abs}]; %#ok<AGROW>

    if strcmp(methods{i}, 'CubicSpline')
        result.cubic_spline_voltage.M = dd_v;
        result.cubic_spline_temp.M = dd_temp;
    end
end

metric_table = cell2table(metric_rows, ...
    'VariableNames', {'method', 'target', 'mae', 'rmse', 'max_abs'});
writetable(metric_table, fullfile(paths.tables_dir, 'interpolation_metrics.csv'));

fig0 = figure('Visible', 'off', 'Color', 'w');
plot(t, v, 'k-', 'LineWidth', 1.5); hold on;
plot(t_nodes, v_nodes, 'ro', 'MarkerFaceColor', 'y', 'MarkerSize', 6);
grid on;
xlabel('Time');
ylabel('Voltage (V)');
title(sprintf('%s 主放电区间电压曲线与抽样节点', battery.name));
legend('原始曲线', '抽样节点', 'Location', 'best');
saveas(fig0, fullfile(paths.figures_dir, 'voltage_original_with_nodes.png'));
close(fig0);

fig1 = figure('Visible', 'off', 'Color', 'w');
plot(t, v, 'k-', 'LineWidth', 1.4); hold on;
plot(t_nodes, v_nodes, 'ko', 'MarkerFaceColor', 'y', 'MarkerSize', 6);
plot(t, voltage_pred.Lagrange, '-', 'LineWidth', 1.1);
plot(t, voltage_pred.Newton, '-', 'LineWidth', 1.1);
plot(t, voltage_pred.PiecewiseLinear, '-', 'LineWidth', 1.4);
plot(t, voltage_pred.CubicSpline, '-', 'LineWidth', 1.6);
grid on;
xlabel('Time');
ylabel('Voltage (V)');
title(sprintf('%s 主放电区间电压曲线插值对比', battery.name));
legend('原始曲线', '抽样节点', 'Lagrange', 'Newton', '分段线性', '三次样条', 'Location', 'best');
saveas(fig1, fullfile(paths.figures_dir, 'voltage_interpolation_comparison.png'));
close(fig1);

fig1b = figure('Visible', 'off', 'Color', 'w');
for i = 1:numel(methods)
    subplot(2, 2, i);
    plot(t, v, 'k-', 'LineWidth', 1.4); hold on;
    plot(t_nodes, v_nodes, 'ko', 'MarkerFaceColor', 'y', 'MarkerSize', 5);
    plot(t, voltage_pred.(methods{i}), 'b-', 'LineWidth', 1.6);
    grid on;
    xlabel('Time');
    ylabel('Voltage (V)');
    title(sprintf('%s 电压插值', method_labels{i}));
    legend('原始曲线', '抽样节点', method_labels{i}, 'Location', 'best');
end
saveas(fig1b, fullfile(paths.figures_dir, 'voltage_interpolation_panels.png'));
close(fig1b);

for i = 1:numel(methods)
    fig_single = figure('Visible', 'off', 'Color', 'w');
    plot(t, v, 'k-', 'LineWidth', 1.5); hold on;
    plot(t_nodes, v_nodes, 'ro', 'MarkerFaceColor', 'y', 'MarkerSize', 6);
    plot(t, voltage_pred.(methods{i}), 'b-', 'LineWidth', 1.8);
    grid on;
    xlabel('Time');
    ylabel('Voltage (V)');
    title(sprintf('%s 与原始电压曲线比较', method_labels{i}));
    legend('原始曲线', '抽样节点', method_labels{i}, 'Location', 'best');
    saveas(fig_single, fullfile(paths.figures_dir, sprintf('voltage_%s_vs_original.png', lower(methods{i}))));
    close(fig_single);
end

fig2a = figure('Visible', 'off', 'Color', 'w');
plot(t, temp, 'k-', 'LineWidth', 1.5); hold on;
plot(t_nodes, temp_nodes, 'ro', 'MarkerFaceColor', 'y', 'MarkerSize', 6);
grid on;
xlabel('Time');
ylabel('Temperature (degC)');
title(sprintf('%s 主放电区间温度曲线与抽样节点', battery.name));
legend('原始曲线', '抽样节点', 'Location', 'best');
saveas(fig2a, fullfile(paths.figures_dir, 'temperature_original_with_nodes.png'));
close(fig2a);

fig2 = figure('Visible', 'off', 'Color', 'w');
plot(t, temp, 'k-', 'LineWidth', 1.4); hold on;
plot(t_nodes, temp_nodes, 'ko', 'MarkerFaceColor', 'y', 'MarkerSize', 6);
plot(t, temp_pred.Lagrange, '-', 'LineWidth', 1.1);
plot(t, temp_pred.Newton, '-', 'LineWidth', 1.1);
plot(t, temp_pred.PiecewiseLinear, '-', 'LineWidth', 1.4);
plot(t, temp_pred.CubicSpline, '-', 'LineWidth', 1.6);
grid on;
xlabel('Time');
ylabel('Temperature (degC)');
title(sprintf('%s 主放电区间温度曲线插值对比', battery.name));
legend('原始曲线', '抽样节点', 'Lagrange', 'Newton', '分段线性', '三次样条', 'Location', 'best');
saveas(fig2, fullfile(paths.figures_dir, 'temperature_interpolation_comparison.png'));
close(fig2);

fig2b = figure('Visible', 'off', 'Color', 'w');
for i = 1:numel(methods)
    subplot(2, 2, i);
    plot(t, temp, 'k-', 'LineWidth', 1.4); hold on;
    plot(t_nodes, temp_nodes, 'ko', 'MarkerFaceColor', 'y', 'MarkerSize', 5);
    plot(t, temp_pred.(methods{i}), 'b-', 'LineWidth', 1.6);
    grid on;
    xlabel('Time');
    ylabel('Temperature (degC)');
    title(sprintf('%s 温度插值', method_labels{i}));
    legend('原始曲线', '抽样节点', method_labels{i}, 'Location', 'best');
end
saveas(fig2b, fullfile(paths.figures_dir, 'temperature_interpolation_panels.png'));
close(fig2b);

for i = 1:numel(methods)
    fig_single = figure('Visible', 'off', 'Color', 'w');
    plot(t, temp, 'k-', 'LineWidth', 1.5); hold on;
    plot(t_nodes, temp_nodes, 'ro', 'MarkerFaceColor', 'y', 'MarkerSize', 6);
    plot(t, temp_pred.(methods{i}), 'b-', 'LineWidth', 1.8);
    grid on;
    xlabel('Time');
    ylabel('Temperature (degC)');
    title(sprintf('%s 与原始温度曲线比较', method_labels{i}));
    legend('原始曲线', '抽样节点', method_labels{i}, 'Location', 'best');
    saveas(fig_single, fullfile(paths.figures_dir, sprintf('temperature_%s_vs_original.png', lower(methods{i}))));
    close(fig_single);
end

result.cycle_full = cycle_full;
result.cycle = cycle;
result.segment_info = segment_info;
result.time = t;
result.voltage = v;
result.temperature = temp;
result.time_nodes = t_nodes;
result.voltage_nodes = v_nodes;
result.temp_nodes = temp_nodes;
result.metric_table = metric_table;
result.voltage_pred = voltage_pred;
result.temp_pred = temp_pred;
result.methods = methods;
result.method_labels = method_labels;
end
