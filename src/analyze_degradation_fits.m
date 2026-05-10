function result = analyze_degradation_fits(battery, paths)
curve = battery.capacity_curve;
curve = curve(isfinite(curve.capacity), :);

x = curve.cycle_index;
y = curve.capacity;
n = numel(x);
train_end = max(8, floor(0.8 * n));
x_train = x(1:train_end);
y_train = y(1:train_end);
x_test = x(train_end + 1:end);
y_test = y(train_end + 1:end);

poly_fits = cell(3, 1);
rows = [];
model_names = strings(0, 1);
model_labels = strings(0, 1);
fit_entries = {};
for deg = 1:3
    fit = polyfit_via_normal_eq(x_train, y_train, deg);
    fit.name = sprintf('poly%d', deg);
    fit.label = sprintf('%d次多项式', deg);
    fit.formula = 'poly';
    fit.y_train_hat = polyval(fit.coef, x_train);
    fit.y_all_hat = polyval(fit.coef, x);
    fit.test_rmse = compute_subset_rmse(fit.coef, x_test, y_test);
    poly_fits{deg} = fit;
    rows = [rows; {fit.name, fit.rmse, fit.test_rmse, fit.max_abs, fit.relative_rmse}]; %#ok<AGROW>
    model_names(end + 1, 1) = string(fit.name); %#ok<AGROW>
    model_labels(end + 1, 1) = string(fit.label); %#ok<AGROW>
    fit_entries{end + 1, 1} = fit; %#ok<AGROW>
end

exp_fit = exponential_fit_linearized(x_train, y_train);
exp_fit.label = '指数拟合';
exp_fit.formula = 'exponential';
exp_fit.test_rmse = compute_exp_test_rmse(exp_fit, x_test, y_test);
exp_fit.y_all_hat = exp_fit.a * exp(exp_fit.b * x);
rows = [rows; {exp_fit.name, exp_fit.rmse, exp_fit.test_rmse, exp_fit.max_abs, exp_fit.relative_rmse}]; %#ok<AGROW>
model_names(end + 1, 1) = string(exp_fit.name); %#ok<AGROW>
model_labels(end + 1, 1) = string(exp_fit.label); %#ok<AGROW>
fit_entries{end + 1, 1} = exp_fit; %#ok<AGROW>

log_fit = logarithmic_fit_linearized(x_train, y_train);
log_fit.label = '对数拟合';
log_fit.formula = 'logarithmic';
log_fit.test_rmse = compute_general_test_rmse(@(xq) log_fit.a + log_fit.b * log(xq), x_test, y_test);
log_fit.y_all_hat = log_fit.a + log_fit.b * log(x);
rows = [rows; {log_fit.name, log_fit.rmse, log_fit.test_rmse, log_fit.max_abs, log_fit.relative_rmse}]; %#ok<AGROW>
model_names(end + 1, 1) = string(log_fit.name); %#ok<AGROW>
model_labels(end + 1, 1) = string(log_fit.label); %#ok<AGROW>
fit_entries{end + 1, 1} = log_fit; %#ok<AGROW>

rec_fit = reciprocal_fit_linearized(x_train, y_train);
rec_fit.label = '倒数拟合';
rec_fit.formula = 'reciprocal';
rec_fit.test_rmse = compute_general_test_rmse(@(xq) rec_fit.a + rec_fit.b ./ xq, x_test, y_test);
rec_fit.y_all_hat = rec_fit.a + rec_fit.b ./ x;
rows = [rows; {rec_fit.name, rec_fit.rmse, rec_fit.test_rmse, rec_fit.max_abs, rec_fit.relative_rmse}]; %#ok<AGROW>
model_names(end + 1, 1) = string(rec_fit.name); %#ok<AGROW>
model_labels(end + 1, 1) = string(rec_fit.label); %#ok<AGROW>
fit_entries{end + 1, 1} = rec_fit; %#ok<AGROW>

pow_fit = power_law_fit_linearized(x_train, y_train);
pow_fit.label = '幂律拟合';
pow_fit.formula = 'powerlaw';
pow_fit.test_rmse = compute_general_test_rmse(@(xq) pow_fit.a * (xq .^ pow_fit.b), x_test, y_test);
pow_fit.y_all_hat = pow_fit.a * (x .^ pow_fit.b);
rows = [rows; {pow_fit.name, pow_fit.rmse, pow_fit.test_rmse, pow_fit.max_abs, pow_fit.relative_rmse}]; %#ok<AGROW>
model_names(end + 1, 1) = string(pow_fit.name); %#ok<AGROW>
model_labels(end + 1, 1) = string(pow_fit.label); %#ok<AGROW>
fit_entries{end + 1, 1} = pow_fit; %#ok<AGROW>

metric_table = cell2table(rows, ...
    'VariableNames', {'model', 'train_rmse', 'test_rmse', 'max_abs', 'relative_rmse'});
writetable(metric_table, fullfile(paths.tables_dir, 'fit_metrics.csv'));

initial_capacity = mean(y(1:min(5, numel(y))));
eol_threshold = 0.8 * initial_capacity;
actual_eol_idx = find(y <= eol_threshold, 1, 'first');
if isempty(actual_eol_idx)
    actual_eol_cycle = NaN;
else
    actual_eol_cycle = x(actual_eol_idx);
end

fig = figure('Visible', 'off', 'Color', 'w');
plot(x, y, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 4); hold on;
colors = lines(numel(fit_entries));
for i = 1:numel(fit_entries)
    plot(x, fit_entries{i}.y_all_hat, 'Color', colors(i, :), 'LineWidth', 1.5);
end
yline(eol_threshold, '--r', '80% EOL', 'LineWidth', 1.2);
grid on;
xlabel('Cycle Index');
ylabel('Capacity (Ah)');
title(sprintf('%s 容量衰减拟合', battery.name));
legend_entries = [{'原始容量'}, cellstr(model_labels.')];
legend(legend_entries{:}, 'Location', 'best');
saveas(fig, fullfile(paths.figures_dir, 'capacity_degradation_fits.png'));
close(fig);

fig_raw = figure('Visible', 'off', 'Color', 'w');
plot(x, y, 'ko-', 'MarkerFaceColor', 'k', 'LineWidth', 1.2, 'MarkerSize', 4); hold on;
plot(x_train, y_train, 'bo', 'MarkerFaceColor', 'b', 'MarkerSize', 4);
if ~isempty(x_test)
    plot(x_test, y_test, 'rs', 'MarkerFaceColor', 'r', 'MarkerSize', 4);
end
yline(eol_threshold, '--r', '80% EOL', 'LineWidth', 1.2);
grid on;
xlabel('Cycle Index');
ylabel('Capacity (Ah)');
title(sprintf('%s 原始容量衰减数据', battery.name));
legend('全部原始容量', '训练集', '测试集', 'EOL 阈值', 'Location', 'best');
saveas(fig_raw, fullfile(paths.figures_dir, 'capacity_raw_data.png'));
close(fig_raw);

fig_panel = figure('Visible', 'off', 'Color', 'w');
n_models = numel(fit_entries);
n_cols = 3;
n_rows = ceil(n_models / n_cols);
for i = 1:n_models
    subplot(n_rows, n_cols, i);
    plot(x, y, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 4); hold on;
    plot(x_train, y_train, 'bo', 'MarkerFaceColor', 'b', 'MarkerSize', 4);
    if ~isempty(x_test)
        plot(x_test, y_test, 'rs', 'MarkerFaceColor', 'r', 'MarkerSize', 4);
    end
    plot(x, fit_entries{i}.y_all_hat, 'm-', 'LineWidth', 1.6);
    yline(eol_threshold, '--r', '80% EOL', 'LineWidth', 1.0);
    grid on;
    xlabel('Cycle Index');
    ylabel('Capacity (Ah)');
    title(sprintf('%s 与原始容量对比', fit_entries{i}.label));
    legend('原始数据', '训练集', '测试集', fit_entries{i}.label, 'EOL 阈值', 'Location', 'best');
end
saveas(fig_panel, fullfile(paths.figures_dir, 'capacity_fit_panels.png'));
close(fig_panel);

for i = 1:n_models
    fig_single = figure('Visible', 'off', 'Color', 'w');
    plot(x, y, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 4); hold on;
    plot(x_train, y_train, 'bo', 'MarkerFaceColor', 'b', 'MarkerSize', 4);
    if ~isempty(x_test)
        plot(x_test, y_test, 'rs', 'MarkerFaceColor', 'r', 'MarkerSize', 4);
    end
    plot(x, fit_entries{i}.y_all_hat, 'm-', 'LineWidth', 1.8);
    yline(eol_threshold, '--r', '80% EOL', 'LineWidth', 1.2);
    grid on;
    xlabel('Cycle Index');
    ylabel('Capacity (Ah)');
    title(sprintf('%s 与原始容量比较', fit_entries{i}.label));
    legend('原始数据', '训练集', '测试集', fit_entries{i}.label, 'EOL 阈值', 'Location', 'best');
    saveas(fig_single, fullfile(paths.figures_dir, sprintf('capacity_fit_%s_vs_original.png', fit_entries{i}.name)));
    close(fig_single);
end

fig_res = figure('Visible', 'off', 'Color', 'w');
hold on;
for i = 1:n_models
    plot(x, y - fit_entries{i}.y_all_hat, '-', 'LineWidth', 1.2);
end
yline(0, '--k');
grid on;
xlabel('Cycle Index');
ylabel('Residual (Ah)');
title(sprintf('%s 容量拟合残差对比', battery.name));
legend(cellstr(model_names), 'Location', 'best');
saveas(fig_res, fullfile(paths.figures_dir, 'capacity_fit_residuals.png'));
close(fig_res);

fit_summary = struct();
for i = 1:n_models
    fit_summary.(fit_entries{i}.name) = fit_entries{i};
end

result.curve = curve;
result.poly_fits = poly_fits;
result.exp_fit = exp_fit;
result.log_fit = log_fit;
result.reciprocal_fit = rec_fit;
result.powerlaw_fit = pow_fit;
result.metric_table = metric_table;
result.fit_summary = fit_summary;
result.initial_capacity = initial_capacity;
result.eol_threshold = eol_threshold;
result.actual_eol_cycle = actual_eol_cycle;
result.model_names = model_names;
result.model_labels = model_labels;
result.fit_entries = fit_entries;
end

function rmse = compute_subset_rmse(coef, x_test, y_test)
if isempty(x_test)
    rmse = NaN;
    return;
end
yhat = polyval(coef, x_test);
rmse = sqrt(mean((yhat - y_test).^2));
end

function rmse = compute_exp_test_rmse(fit, x_test, y_test)
if isempty(x_test)
    rmse = NaN;
    return;
end
yhat = fit.a * exp(fit.b * x_test);
rmse = sqrt(mean((yhat - y_test).^2));
end

function rmse = compute_general_test_rmse(model_fun, x_test, y_test)
if isempty(x_test)
    rmse = NaN;
    return;
end
yhat = model_fun(x_test);
rmse = sqrt(mean((yhat - y_test).^2));
end
