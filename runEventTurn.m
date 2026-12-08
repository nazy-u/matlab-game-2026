% Runs one random event and returns its updated events, stats, and any unlock
% Input: scene, current subject/location, clock, and UI panels
% Output: updated event list (cool down/completions), stat changes, which
% stats panel is active, and new unlocked activities
function [events, stats, showAllStats, newUnlock] = runEventTurn( ...
    game, scene, events, day, currentTime, subject, place, stats, ...
    statsPanel, storyPanel, choicePanels, showAllStats)

% Initialize new unlocks as none
newUnlock = "";

event = triggerRandomEvent(events, day);
waitRerolls = 0;

while true
    drawScene(game, scene);

    % Update stats panel
    set(statsPanel, 'String', ...
        statsSummary(stats, day, currentTime, showAllStats));
    
    % Chance title to new location
    title(place);
    set(gca, 'XTick', [], 'YTick', []);
    
    % Get all event choices
    choices = [event.Choice1, event.Choice2, event.Choice3];
    
    % Remove any empty ones
    choices = choices(choices ~= "");

    % Give each choice a number input as an array to be called on later
    choiceNumbers = 1:length(choices);

    % Find the reroll/wait option
    waitChoice = find(choices == "Wait", 1);
    
    % Let player reroll their event if they pull Nothing
    canReroll = event.Name == "Nothing Happens" && ~isempty(waitChoice);

    % Allow three rerolls, then remove wait
    if canReroll && waitRerolls < 3
        choices(waitChoice) = "Wait (reroll " + (waitRerolls + 1) + "/3)";

    elseif canReroll
        choices(waitChoice) = [];
        choiceNumbers(waitChoice) = [];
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

    % Get input from user for option
    % Only accept valid inputs 1-length(options), and 9 for stats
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

    % See what event the players key input correlates with
    selectedChoice = choiceNumbers(choiceIndex);
    if canReroll && selectedChoice == waitChoice
        waitRerolls = waitRerolls + 1;
        event = triggerRandomEvent(events, day);
        continue
    end
    break
end

% If player picks the first option, save it as completed
% If player picks second option, only for 
%    the specific events listed save it as completed

% Used to update completeEvent with the number of completions
completed = selectedChoice == 1 || ...
    (selectedChoice == 2 && any(event.Name == ...
    ["The Group Project", "The Lost Item", "The Lost Assignment", ...
    "The Dropped Stack", "Nodding Off", "The Pop Quiz"]));

% Save what previous stats are to show what changed
previousStats = stats;
selectedLabel = choices(choiceIndex);
[stats, outcome] = applyEvent( ...
    event.Name, selectedChoice, stats, place, subject);
events = completeEvent(events, event, day, completed);

% If player picked one of these, add the unlock as well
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

% Let player know what changed
set(storyPanel, 'String', "You Chose: " + selectedLabel + ...
    newline + newline + outcome);
showContinueChoice(choicePanels);

% Show the story outcome first, then show stat changes/unlocks if any
showAllStats = waitForContinue( ...
    game, statsPanel, stats, day, currentTime, showAllStats);

% ONLY display this next pop-up if their stats changed, or they unlocked
% something new
if ~isequal(previousStats, stats) || newUnlock ~= ""
    set(statsPanel, 'String', statsSummary(stats, day, currentTime, showAllStats, previousStats));
    changeText = describeStatChanges(previousStats, stats); % Show changed stats
    
    % New activity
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

% Calculate and display how likely the event is to be succeesful based on
% their stats

% Takes into consideration their grade in the subject, charisma,
% intelligence, and popularity stats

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
elseif eventName == "The Jammed Locker"
    successChoice = 1;
    statNames = ["Charisma", "Popularity"];
end

% If there is no success odds, then leave it empty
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

% Text correlating to likelihood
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

% Add padding/line-break
text = newline + strjoin(rankDetails, " | ") + ...
    newline + "Success odds: " + percentage + "%. " + description;
end
