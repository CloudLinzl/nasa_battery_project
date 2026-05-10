function info = ensure_dataset_available(paths)
mat_files = dir(fullfile(paths.raw_dir, '**', '*.mat'));
if ~isempty(mat_files)
    info.status = 'ready';
    info.status_message = sprintf('已找到 %d 个 .mat 文件', numel(mat_files));
    info.extracted = false;
    return;
end

info.status = 'missing';
info.status_message = '未发现原始数据，请将 NASA 电池数据的 .mat 文件放入 data/raw 目录';
info.extracted = false;
end
