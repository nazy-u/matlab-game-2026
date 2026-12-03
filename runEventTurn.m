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
if completed
    set(storyPanel, 'String', event.Name + " - completed");
else
    set(storyPanel, 'String', event.Name + " - skipped");
end
xlabel("");
pause(1.5);
set(statsPanel, 'String', statsSummary(stats));
end
