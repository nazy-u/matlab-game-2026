function [events, stats] = runEventTurn( ...
    game, scene, events, day, place, stats, statsPanel, storyPanel, choicePanels)
event = triggerRandomEvent(events, day);
waitRerolls = 0;

while true
    drawScene(game, scene);
    title(place + " - Day " + day);
    set(gca, 'XTick', [], 'YTick', []);

    choices = [event.Choice1, event.Choice2, event.Choice3];
    choices = choices(choices ~= "");
    choiceNumbers = 1:length(choices);

    canReroll = strcmp(place, "Hallway") && ...
        strcmp(event.Name, "Nothing Happens") && waitRerolls < 3;
    if canReroll
        choices(1) = "Wait (reroll " + (waitRerolls + 1) + "/3)";
    elseif strcmp(place, "Hallway") && ...
            strcmp(event.Name, "Nothing Happens") && waitRerolls == 3
        choices = choices(2);
        choiceNumbers = 2;
    end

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
    while ~any(choiceIndex == 1:length(choices))
        key = getKeyboardInput(game);
        choiceIndex = str2double(key);
    end

    selectedChoice = choiceNumbers(choiceIndex);
    if canReroll && selectedChoice == 1
        waitRerolls = waitRerolls + 1;
        event = triggerRandomEvent(events, day);
        continue
    end
    break
end

completed = selectedChoice == 1 || ...
    (selectedChoice == 2 && any(strcmp(event.Name, ...
    ["The Group Project", "The Lost Item", "The Lost Assignment", ...
    "The Dropped Stack", "Nodding Off"])));
previousStats = stats;
stats = applyEvent(event.Name, selectedChoice, stats, place);
events = completeEvent(events, event, day, completed);
set(statsPanel, 'String', statsSummary(stats, day, previousStats));

drawScene(game, scene);
changeText = describeChanges(previousStats, stats);
set(storyPanel, 'String', "You Chose: " + choices(choiceIndex) + ...
    newline + newline + "Stats Change: " + changeText);
xlabel("");
pause(1.5);
set(statsPanel, 'String', statsSummary(stats, day));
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
    text = strjoin(changes, " | ");
end
end
