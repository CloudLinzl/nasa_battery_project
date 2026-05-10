function selected_file = select_study_battery(battery_files)
preferred = ["B0005", "B0006", "B0007", "B0018"];
selected_file = battery_files(1);

for i = 1:numel(preferred)
    match_idx = find(contains(lower(battery_files), lower(preferred(i))), 1, 'first');
    if ~isempty(match_idx)
        selected_file = battery_files(match_idx);
        return;
    end
end
end
