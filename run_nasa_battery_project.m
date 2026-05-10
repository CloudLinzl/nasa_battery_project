clear;
clc;
close all;

project_root = fileparts(mfilename('fullpath'));
addpath(fullfile(project_root, 'src'));

paths = project_paths(project_root);
ensure_project_dirs(paths);
raw_info = ensure_dataset_available(paths);

fprintf('NASA 电池项目启动\n');
fprintf('项目目录：%s\n', project_root);
fprintf('原始数据目录：%s\n', paths.raw_dir);
fprintf('数据准备状态：%s\n\n', raw_info.status_message);

battery_files = discover_battery_files(paths.raw_dir);
if isempty(battery_files)
    error('在 %s 中未找到任何 .mat 电池数据文件。', paths.raw_dir);
end

study_file = select_study_battery(battery_files);
battery = load_nasa_battery(study_file);

fprintf('选定研究对象：%s\n', char(battery.name));
fprintf('放电循环数：%d\n', numel(battery.discharge_cycles));
fprintf('容量记录数：%d\n\n', sum(~isnan(battery.capacity_curve.capacity)));

save(fullfile(paths.processed_dir, 'selected_battery.mat'), 'battery');
writetable(battery.capacity_curve, fullfile(paths.tables_dir, 'capacity_curve.csv'));

interpolation_result = analyze_interpolation(battery, paths);
integration_result = analyze_integration(battery, paths);
fit_result = analyze_degradation_fits(battery, paths);
root_result = analyze_root_finding(battery, interpolation_result, fit_result, paths);

write_project_report(paths, battery, interpolation_result, integration_result, fit_result, root_result, raw_info);

fprintf('项目运行完成。\n');
fprintf('报告文件：%s\n', fullfile(paths.reports_dir, 'project_report.md'));
fprintf('图像目录：%s\n', paths.figures_dir);
fprintf('表格目录：%s\n', paths.tables_dir);
