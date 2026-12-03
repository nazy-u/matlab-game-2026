function text = statsSummary(stats, currentDay, currentTime, showAllStats, previousStats)
if showAllStats
    groupNames = {'Subjects:', 'Skills:'};
    groups = {{'Math', 'English', 'History', 'Science'}, ...
        {'Intelligence', 'Charisma', 'Popularity'}};
    lines = {};
else
    title = 'DAILY STATS';
    groupNames = {'Health & Needs:'};
    groups = {{'Health', 'Hunger', 'Fatigue', 'Stress'}};
    lines = {title; sprintf('Day %d: %s', currentDay, formatGameTime(currentTime)); ''};
end

for group = 1:length(groups)
    if group > 1
        lines{end + 1, 1} = '';
    end
    if ~isempty(groupNames{group})
        lines{end + 1, 1} = groupNames{group};
    end

    fields = groups{group};
    for i = 1:length(fields)
        name = fields{i};
        valueText = sprintf('%s: %g', name, stats.(name));

        if nargin > 4
            change = stats.(name) - previousStats.(name);
            if change ~= 0
                valueText = sprintf('%s: %g (%+g)', ...
                    name, stats.(name), change);
            end
        end

        lines{end + 1, 1} = valueText;
    end
end

lines{end + 1, 1} = '';
lines{end + 1, 1} = 'Press 9 to switch stats';
text = strjoin(lines, sprintf('\n'));
end
