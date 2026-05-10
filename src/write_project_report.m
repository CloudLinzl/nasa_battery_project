function write_project_report(paths, battery, interpolation_result, integration_result, fit_result, root_result, raw_info)
report_file = fullfile(paths.reports_dir, 'project_report.md');
fid = fopen(report_file, 'w');
if fid == -1
    error('无法写入报告文件：%s', report_file);
end
cleanup = onCleanup(@() fclose(fid));

fprintf(fid, '# NASA 电池数值计算方法大作业报告\n\n');
fprintf(fid, '## 1. 项目概述\n\n');
fprintf(fid, '- 研究对象：`%s`\n', char(battery.name));
fprintf(fid, '- 原始数据文件：`%s`\n', char(battery.source_file));
fprintf(fid, '- 数据准备状态：`%s`\n', raw_info.status_message);
fprintf(fid, '- 放电循环数：`%d`\n', numel(battery.discharge_cycles));
fprintf(fid, '- 容量记录数：`%d`\n\n', sum(~isnan(battery.capacity_curve.capacity)));

fprintf(fid, '## 2. 单次放电曲线插值重建\n\n');
fprintf(fid, '选取代表性放电循环后，先依据电流阈值自动截取主放电区间，再对该区间的电压-时间与温度-时间曲线进行重建。使用的方法包括 Lagrange、Newton、分段线性与三次样条。\n\n');
fprintf(fid, '- 原始 discharge 记录长度：`%d`\n', interpolation_result.segment_info.original_length);
fprintf(fid, '- 主放电区间长度：`%d`\n', interpolation_result.segment_info.segment_length);
fprintf(fid, '- 主放电时间范围：`[%.3f, %.3f]`\n\n', interpolation_result.segment_info.start_time, interpolation_result.segment_info.end_time);
fprintf(fid, '本部分新增图像包括：原始曲线与抽样节点图、四种方法总对比图、四宫格分方法图，以及每种方法与原始数据的单独对比图。\n\n');
write_table_markdown(fid, interpolation_result.metric_table);
fprintf(fid, '![Voltage Raw](%s)\n\n', fullfile(paths.figures_dir, 'voltage_original_with_nodes.png'));
fprintf(fid, '\n![Voltage](%s)\n\n', fullfile(paths.figures_dir, 'voltage_interpolation_comparison.png'));
fprintf(fid, '![Voltage Panels](%s)\n\n', fullfile(paths.figures_dir, 'voltage_interpolation_panels.png'));
fprintf(fid, '![Temperature Raw](%s)\n\n', fullfile(paths.figures_dir, 'temperature_original_with_nodes.png'));
fprintf(fid, '![Temperature](%s)\n\n', fullfile(paths.figures_dir, 'temperature_interpolation_comparison.png'));
fprintf(fid, '![Temperature Panels](%s)\n\n', fullfile(paths.figures_dir, 'temperature_interpolation_panels.png'));

fprintf(fid, '## 3. 数值积分计算容量与能量\n\n');
fprintf(fid, '本节积分对象同样采用主放电区间，而不直接使用包含静置或恢复尾段的完整 discharge 记录。\n\n');
fprintf(fid, '- 参考容量：`%.6f Ah`\n', integration_result.reference.capacity);
fprintf(fid, '- 记录容量：`%.6f Ah`\n', integration_result.recorded_capacity);
fprintf(fid, '- 参考能量：`%.6f Wh`\n\n', integration_result.reference.energy);
write_table_markdown(fid, integration_result.metric_table);
fprintf(fid, '\n![Integration Error](%s)\n\n', fullfile(paths.figures_dir, 'integration_error_comparison.png'));

fprintf(fid, '## 4. 容量衰减拟合\n\n');
fprintf(fid, '- 初始容量均值：`%.6f Ah`\n', fit_result.initial_capacity);
fprintf(fid, '- EOL 阈值（80%%）：`%.6f Ah`\n', fit_result.eol_threshold);
fprintf(fid, '- 实际 EOL 循环：`%s`\n\n', format_nan_number(fit_result.actual_eol_cycle));
fprintf(fid, '本部分新增图像包括：原始容量数据图、多模型总对比图、分模型面板图，以及每个模型与原始数据的单独对比图和残差图。\n\n');
write_table_markdown(fid, fit_result.metric_table);
fprintf(fid, '![Capacity Raw](%s)\n\n', fullfile(paths.figures_dir, 'capacity_raw_data.png'));
fprintf(fid, '\n![Fits](%s)\n\n', fullfile(paths.figures_dir, 'capacity_degradation_fits.png'));
fprintf(fid, '![Fit Panels](%s)\n\n', fullfile(paths.figures_dir, 'capacity_fit_panels.png'));
fprintf(fid, '![Fit Residuals](%s)\n\n', fullfile(paths.figures_dir, 'capacity_fit_residuals.png'));

fprintf(fid, '## 5. 求根预测结果\n\n');
fprintf(fid, '- 电压截止阈值：`%.6f V`\n', root_result.cutoff_voltage);
fprintf(fid, '- 用于寿命预测的最佳模型：`%s`\n\n', root_result.best_model_name);
write_table_markdown(fid, root_result.metric_table);

fprintf(fid, '\n## 6. 结论\n\n');
fprintf(fid, '- 三次样条通常在放电曲线重建中兼顾平滑性与误差控制。\n');
fprintf(fid, '- Simpson 与 Romberg 在容量/能量积分上通常具有更高精度，但也更依赖节点规则性。\n');
fprintf(fid, '- 容量退化拟合中，训练误差较小的模型不一定具有最佳外推能力，应结合测试误差与阈值求解稳定性综合判断。\n');
end

function write_table_markdown(fid, tbl)
vars = tbl.Properties.VariableNames;
fprintf(fid, '|');
for i = 1:numel(vars)
    fprintf(fid, ' %s |', vars{i});
end
fprintf(fid, '\n|');
for i = 1:numel(vars)
    fprintf(fid, '---|');
end
fprintf(fid, '\n');

for r = 1:height(tbl)
    fprintf(fid, '|');
    for c = 1:width(tbl)
        value = tbl{r, c};
        fprintf(fid, ' %s |', cell_value_to_string(value));
    end
    fprintf(fid, '\n');
end
fprintf(fid, '\n');
end

function text = cell_value_to_string(value)
if iscell(value)
    value = value{1};
end
if isstring(value) || ischar(value)
    text = char(string(value));
elseif isnumeric(value)
    if isscalar(value)
        text = format_nan_number(value);
    else
        text = mat2str(value);
    end
else
    text = char(string(value));
end
end

function text = format_nan_number(value)
if isnan(value)
    text = 'NaN';
else
    text = sprintf('%.6f', value);
end
end
