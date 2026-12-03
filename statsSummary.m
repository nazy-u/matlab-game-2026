function text = statsSummary(stats, currentDay, currentTime, showAllStats, previousStats)
if showAllStats
    title = 'ACADEMICS & SKILLS';
    groupNames = {'SUBJECT GRADES', 'SKILLS & MONEY'};
    groups = {{'Math', 'English', 'History', 'Science'}, ...
        {'Intelligence', 'Charisma', 'Popularity', 'Money'}};
else
    title = 'DAILY STATS';
    groupNames = {'HEALTH & NEEDS'};
    groups = {{'Health', 'Hunger', 'Fatigue', 'Stress'}};
end

lines = {title; sprintf('Day %d: %s', currentDay, formatGameTime(currentTime)); ''};

for group = 1:length(groups)
    if group > 1
        lines{end + 1, 1} = '';
    end
    lines{end + 1, 1} = groupNames{group};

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
