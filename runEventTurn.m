function [events, stats, showAllStats, newUnlock] = runEventTurn( ...
    game, scene, events, day, currentTime, subject, place, stats, ...
    statsPanel, storyPanel, choicePanels, showAllStats)
newUnlock = "";
event = triggerRandomEvent(events, day);
waitRerolls = 0;

while true
    drawScene(game, scene);
    set(statsPanel, 'String', ...
        statsSummary(stats, day, currentTime, showAllStats));
    title(place);
    set(gca, 'XTick', [], 'YTick', []);

    choices = [event.Choice1, event.Choice2, event.Choice3];
    choices = choices(choices ~= "");
    choiceNumbers = 1:length(choices);

    waitChoice = find(choices == "Wait", 1);
    canReroll = event.Name == "Nothing Happens" && ~isempty(waitChoice);
    if canReroll && waitRerolls < 3
        choices(waitChoice) = "Wait (reroll " + (waitRerolls + 1) + "/3)";
    elseif canReroll
        choices(waitChoice) = [];
        choiceNumbers(waitChoice) = [];
    end

    if isempty(choices)
        error('Event "%s" must have at least one choice.', event.Name);
    end

    oddsText = eventOddsText(event.Name, choiceNumbers, stats, subject);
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
        if key == '9'
            showAllStats = ~showAllStats;
            set(statsPanel, 'String', ...
                statsSummary(stats, day, currentTime, showAllStats));
            continue
        end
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
    (selectedChoice == 2 && any(event.Name == ...
    ["The Group Project", "The Lost Item", "The Lost Assignment", ...
    "The Dropped Stack", "Nodding Off", "The Pop Quiz"]));
previousStats = stats;
selectedLabel = choices(choiceIndex);
[stats, outcome] = applyEvent( ...
    event.Name, selectedChoice, stats, place, subject);
events = completeEvent(events, event, day, completed);
if selectedChoice == 1
    if event.Name == "The Struggling Classmate"
        newUnlock = "Study Group";
    elseif event.Name == "The Wandering Kitten"
        newUnlock = "Kitten Care";
    elseif event.Name == "The Desperate Club Leader"
        newUnlock = "Club Hangout";
    end
end

drawScene(game, scene);
set(storyPanel, 'String', "You Chose: " + selectedLabel + ...
    newline + newline + outcome);
showContinueChoice(choicePanels);
showAllStats = waitForContinue( ...
    game, statsPanel, stats, day, currentTime, showAllStats);

if ~isequal(previousStats, stats) || newUnlock ~= ""
    set(statsPanel, 'String', statsSummary( ...
        stats, day, currentTime, showAllStats, previousStats));
    changeText = describeStatChanges(previousStats, stats);
    if newUnlock ~= ""
        changeText = changeText + newline + ...
            "Unlocked after-school activity: " + newUnlock;
    end
    set(storyPanel, 'String', "You Chose: " + selectedLabel + ...
        newline + newline + "Stats Change: " + changeText);
    showAllStats = waitForContinue( ...
        game, statsPanel, stats, day, currentTime, showAllStats);
end

set(statsPanel, 'String', ...
    statsSummary(stats, day, currentTime, showAllStats));
end

function showContinueChoice(choicePanels)
set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
set(choicePanels(2:3), 'String', '', 'Visible', 'off');
xlabel("");
end

function showAllStats = waitForContinue( ...
    game, statsPanel, stats, day, currentTime, showAllStats)
while true
    key = getKeyboardInput(game);
    if key == '9'
        showAllStats = ~showAllStats;
        set(statsPanel, 'String', ...
            statsSummary(stats, day, currentTime, showAllStats));
    elseif key == '1'
        break
    end
end
end

function text = eventOddsText(eventName, choiceNumbers, stats, subject)
successChoice = 0;
statNames = strings(1, 0);

if eventName == "The Pop Quiz"
    successChoice = 1;
    statNames = [subject, "Intelligence"];
elseif eventName == "The Group Project"
    successChoice = 1;
    statNames = ["Charisma", "Popularity", "Intelligence"];
elseif eventName == "The Surprise Presentation"
    successChoice = 1;
    statNames = ["Charisma", "Intelligence", subject];
elseif eventName == "The Lost Item"
    successChoice = 2;
    statNames = "Charisma";
elseif eventName == "The Lucky Vending Machine"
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
