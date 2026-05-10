function paths = project_paths(project_root)
paths.project_root = project_root;
paths.raw_dir = fullfile(project_root, 'data', 'raw');
paths.processed_dir = fullfile(project_root, 'data', 'processed');
paths.output_dir = fullfile(project_root, 'outputs');
paths.figures_dir = fullfile(project_root, 'outputs', 'figures');
paths.tables_dir = fullfile(project_root, 'outputs', 'tables');
paths.reports_dir = fullfile(project_root, 'outputs', 'reports');
end
