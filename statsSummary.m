function text = statsSummary(stats, currentDay, currentTime, showAllStats, previousStats)
if showAllStats
    title = 'SCHOOL & CUMULATIVE STATS';
    fields = {'Math', 'English', 'History', 'Science', ...
        'Intelligence', 'Charisma', 'Popularity', 'Money'};
else
    title = 'DAILY STATS';
    fields = {'Health', 'Hunger', 'Fatigue', 'Stress'};
end

lines = cell(length(fields) + 3, 1);
lines{1} = title;
lines{2} = sprintf('Day %d - %s', currentDay, formatGameTime(currentTime));
lines{3} = 'Press S to switch stats';

for i = 1:length(fields)
    name = fields{i};
    lines{i + 3} = sprintf('%s: %g', name, stats.(name));

    if nargin > 4
        change = stats.(name) - previousStats.(name);
        if change ~= 0
            lines{i + 3} = sprintf('%s: %g (%+g)', ...
                name, stats.(name), change);
        end
    end
end

text = strjoin(lines, sprintf('\n'));
end
