function text = statsSummary(stats, previousStats)
fields = fieldnames(stats);
lines = cell(length(fields) + 1, 1);
lines{1} = 'PLAYER STATS';

for i = 1:length(fields)
    name = fields{i};
    lines{i + 1} = sprintf('%s: %g', name, stats.(name));

    if nargin > 1
        change = stats.(name) - previousStats.(name);
        if change ~= 0
            lines{i + 1} = sprintf('%s: %g (%+g)', ...
                name, stats.(name), change);
        end
    end
end

text = strjoin(lines, sprintf('\n'));
end
