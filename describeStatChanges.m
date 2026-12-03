function text = describeStatChanges(previousStats, stats)
fields = fieldnames(stats);
changes = {};
for i = 1:length(fields)
    name = fields{i};
    change = stats.(name) - previousStats.(name);
    if change ~= 0
        changes{end + 1} = sprintf('%s: %+g', name, change);
    end
end
if isempty(changes)
    text = "No stats changed.";
else
    text = string(strjoin(changes, " | "));
end
end
