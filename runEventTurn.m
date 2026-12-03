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

    waitChoice = find(choices == "Wait", 1);
    canReroll = strcmp(event.Name, "Nothing Happens") && ~isempty(waitChoice);
    if canReroll && waitRerolls < 3
        choices(waitChoice) = "Wait (reroll " + (waitRerolls + 1) + "/3)";
    elseif canReroll
        choices(waitChoice) = [];
        choiceNumbers(waitChoice) = [];
    end

    if isempty(choices)
        error('Event "%s" must have at least one choice.', event.Name);
    end

    oddsText = eventOddsText(event.Name, choiceNumbers, stats);
    set(storyPanel, 'String', event.Name + newline + event.Story + oddsText);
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
    if canReroll && selectedChoice == waitChoice
        waitRerolls = waitRerolls + 1;
        event = triggerRandomEvent(events, day);
        continue
    end
    break
end

completed = selectedChoice == 1 || ...
    (selectedChoice == 2 && any(strcmp(event.Name, ...
    ["The Group Project", "The Lost Item", "The Lost Assignment", ...
    "The Dropped Stack", "Nodding Off", "The Pop Quiz"])));
previousStats = stats;
selectedLabel = choices(choiceIndex);
[stats, outcome] = applyEvent(event.Name, selectedChoice, stats, place);
events = completeEvent(events, event, day, completed);

drawScene(game, scene);
set(storyPanel, 'String', "You Chose: " + selectedLabel + ...
    newline + newline + outcome);
showContinueChoice(choicePanels);
waitForContinue(game);

if ~isequal(previousStats, stats)
    set(statsPanel, 'String', statsSummary(stats, day, previousStats));
    changeText = describeChanges(previousStats, stats);
    set(storyPanel, 'String', "You Chose: " + selectedLabel + ...
        newline + newline + "Stats Change: " + changeText);
    waitForContinue(game);
end

set(statsPanel, 'String', statsSummary(stats, day));
end

function showContinueChoice(choicePanels)
set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
set(choicePanels(2:3), 'String', '', 'Visible', 'off');
xlabel("");
end

function waitForContinue(game)
while true
    key = getKeyboardInput(game);
    if strcmp(key, '1')
        break
    end
end
end

function text = eventOddsText(eventName, choiceNumbers, stats)
successChoice = 0;
statNames = strings(1, 0);

if strcmp(eventName, "The Pop Quiz")
    successChoice = 1;
    statNames = ["Grade", "Intelligence"];
elseif strcmp(eventName, "The Group Project")
    successChoice = 1;
    statNames = ["Charisma", "Popularity", "Intelligence"];
elseif strcmp(eventName, "The Surprise Presentation")
    successChoice = 1;
    statNames = ["Charisma", "Intelligence", "Grade"];
elseif strcmp(eventName, "The Lost Item")
    successChoice = 2;
    statNames = "Charisma";
elseif strcmp(eventName, "The Lucky Vending Machine")
    successChoice = 1;
    statNames = ["Charisma", "Popularity"];
end

if ~any(choiceNumbers == successChoice)
    text = "";
    return
end

[chance, ranks] = eventSuccessChance(stats, statNames);
rankDetails = strings(1, length(statNames));
for i = 1:length(statNames)
    rankDetails(i) = statNames(i) + ": " + ranks(i);
end

chancePercent = chance * 100;
percentage = string(sprintf('%.1f', chancePercent));
if chancePercent >= 70
    description = "You have a much better chance.";
elseif chancePercent >= 60
    description = "You have a better chance.";
elseif chancePercent >= 50
    description = "You have a fair chance.";
elseif chancePercent >= 40
    description = "You have a worse chance.";
else
    description = "You have a much worse chance.";
end

text = newline + strjoin(rankDetails, " | ") + ...
    newline + "Success odds: " + percentage + "%. " + description;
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
