function text = statsSummary(stats, currentDay, previousStats)
fields = fieldnames(stats);
lines = cell(length(fields) + 2, 1);
lines{1} = 'PLAYER STATS';
lines{2} = sprintf('Current Day: %d', currentDay);

for i = 1:length(fields)
    name = fields{i};
    lines{i + 2} = sprintf('%s: %g', name, stats.(name));

    if nargin > 2
        change = stats.(name) - previousStats.(name);
        if change ~= 0
            lines{i + 2} = sprintf('%s: %g (%+g)', ...
                name, stats.(name), change);
        end
    end
end

text = strjoin(lines, sprintf('\n'));
end
