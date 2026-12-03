% Runs one random event and returns its updated events, stats, and any unlock.
% The inputs provide the scene, current subject/location, clock, and UI panels.
function [events, stats, showAllStats, newUnlock] = runEventTurn( ...
    game, scene, events, day, currentTime, subject, place, stats, ...
    statsPanel, storyPanel, choicePanels, showAllStats)
% Empty means this event did not unlock an after-school activity.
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
    % Keep original choice numbers so removing Wait won't change event behavior.
    choiceNumbers = 1:length(choices);

    waitChoice = find(choices == "Wait", 1);
    canReroll = event.Name == "Nothing Happens" && ~isempty(waitChoice);
    % Allow three rerolls, then remove Wait so the player must resolve the event.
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

    % Ignore keys that are not a visible choice; 9 only toggles the stats panel.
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

    % Translate the displayed menu position back to the event's original choice.
    selectedChoice = choiceNumbers(choiceIndex);
    if canReroll && selectedChoice == waitChoice
        waitRerolls = waitRerolls + 1;
        event = triggerRandomEvent(events, day);
        continue
    end
    break
end

% Some events count specific choices as completed; other choices are skips.
completed = selectedChoice == 1 || ...
    (selectedChoice == 2 && any(event.Name == ...
    ["The Group Project", "The Lost Item", "The Lost Assignment", ...
    "The Dropped Stack", "Nodding Off", "The Pop Quiz"]));
% Save the before-state so the next screen can show exactly what changed.
previousStats = stats;
selectedLabel = choices(choiceIndex);
[stats, outcome] = applyEvent( ...
    event.Name, selectedChoice, stats, place, subject);
events = completeEvent(events, event, day, completed);
% The helpful first choice in these events unlocks a later activity.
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
% Show the story outcome first, then show stat changes/unlocks if applicable.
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

% Sets the standard Continue prompt and hides unused choice boxes.
function showContinueChoice(choicePanels)
set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
set(choicePanels(2:3), 'String', '', 'Visible', 'off');
xlabel("");
end

% Waits for Continue and allows the player to switch stat views with 9.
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

% Builds the rank and success-chance text for events that have a probability roll.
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

% Do not show odds if this event's success option is not currently available.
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
