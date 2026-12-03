function text = statsSummary(stats, currentDay, currentTime, showAllStats, previousStats)
if showAllStats
    title = 'SCHOOL & CUMULATIVE STATS';
    fields = {'Math', 'English', 'History', 'Science', ...
        'Intelligence', 'Charisma', 'Popularity', 'Money'};
else
    title = 'DAILY STATS';
    fields = {'Health', 'Hunger', 'Fatigue', 'Stress'};
end

lines = cell(length(fields) + 4, 1);
lines{1} = title;
lines{2} = sprintf('Day %d: %s', currentDay, formatGameTime(currentTime));

for i = 1:length(fields)
    name = fields{i};
    lines{i + 2} = sprintf('%s: %g', name, stats.(name));

    if nargin > 4
        change = stats.(name) - previousStats.(name);
        if change ~= 0
            lines{i + 2} = sprintf('%s: %g (%+g)', ...
                name, stats.(name), change);
        end
    end
end

lines{length(fields) + 3} = '';
lines{length(fields) + 4} = 'Press 9 to switch stats';
text = strjoin(lines, sprintf('\n'));
end
