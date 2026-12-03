function [events, stats] = runEventTurn( ...
    game, scene, events, day, place, stats, statsPanel, storyPanel, choicePanels)
event = triggerRandomEvent(events, day);

drawScene(game, scene);
title(place + " - Day " + day);
set(gca, 'XTick', [], 'YTick', []);
choices = [event.Choice1, event.Choice2, event.Choice3];
choices = choices(choices ~= "");
if isempty(choices)
    error('Event "%s" must have at least one choice.', event.Name);
end

set(storyPanel, 'String', event.Name + newline + newline + event.Story);
for i = 1:3
    if i <= length(choices)
        set(choicePanels(i), 'String', i + ". " + choices(i), 'Visible', 'on');
    else
        set(choicePanels(i), 'String', '', 'Visible', 'off');
    end
end

choiceIndex = 0;
validChoices = 1:length(choices);
while ~any(choiceIndex == validChoices)
    key = getKeyboardInput(game);
    choiceIndex = str2double(key);
end

completed = choiceIndex == 1 || ...
    (choiceIndex == 2 && any(strcmp(event.Name, ...
    ["The Group Project", "The Lost Item", "The Lost Assignment", ...
    "The Dropped Stack", "Nodding Off"])));
previousStats = stats;
stats = applyEvent(event.Name, choiceIndex, stats, place);
events = completeEvent(events, event, day, completed);
set(statsPanel, 'String', statsSummary(stats, previousStats));

drawScene(game, scene);
changeText = describeChanges(previousStats, stats);
set(storyPanel, 'String', event.Name + newline + newline + event.Story + ...
    newline + newline + "You chose: " + choices(choiceIndex) + ...
    newline + newline + changeText);
xlabel("");
pause(1.5);
set(statsPanel, 'String', statsSummary(stats));
end

function text = describeChanges(previousStats, stats)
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
    text = "Stat changes:" + newline + strjoin(changes, newline);
end
end
