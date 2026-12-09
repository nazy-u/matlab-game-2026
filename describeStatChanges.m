function text = describeStatChanges(previousStats, stats)
fields = fieldnames(stats);
changes = {};
hiddenDecrease = false;
for i = 1:length(fields)
    name = fields{i};
    change = stats.(name) - previousStats.(name);
    if change ~= 0
        isHiddenDecrease = ...
            (strcmp(name, 'Health') || strcmp(name, 'Hunger')) && change < 0;
        if isHiddenDecrease
            hiddenDecrease = true;
        else
            changes{end + 1} = sprintf('%s: %+g', name, change);
        end
    end
end
if isempty(changes)
    if hiddenDecrease
        text = "No other stat changes.";
    else
        text = "No stats changed.";
    end
else
    text = string(strjoin(changes, " | "));
end
end
