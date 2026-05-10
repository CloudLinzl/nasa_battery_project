function files = discover_battery_files(raw_dir)
listing = dir(fullfile(raw_dir, '**', '*.mat'));
files = strings(0, 1);
for i = 1:numel(listing)
    if contains(listing(i).name, '.mat')
        files(end + 1, 1) = string(fullfile(listing(i).folder, listing(i).name)); %#ok<AGROW>
    end
end
files = sort(files);
end
