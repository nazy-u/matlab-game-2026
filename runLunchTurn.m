% Runs the lunch choice and returns updated game state, including any event unlock

function [events, stats, showAllStats, currentTime, newUnlock] = ...
    runLunchTurn(game, events, day, currentTime, subjects, stats, ...
    statsPanel, storyPanel, choicePanels, showAllStats, unlockedActivities)

newUnlock = "";

% Set scene to hallway
drawScene(game, hallway());

title("Hallway");

% Hide column/row markers
set(gca, 'XTick', [], 'YTick', []);

% Update stats panel, and hide old choices
set(statsPanel, 'String', ...
    statsSummary(stats, day, currentTime, showAllStats));
set(choicePanels, 'Visible', 'off');

% Get input from user on whether they want to go to lunch or skip it
[choice, showAllStats] = getMenuChoice( ...
    game, "Lunch time. Where do you want to go?", ...
    ["Head to the cafeteria", "Skip lunch"], stats, day, currentTime, ...
    statsPanel, storyPanel, showAllStats);

% Go to cafeteria choice
if choice == 1
    [stats, showAllStats, currentTime] = runCafeteriaLunch( ...
        game, day, currentTime, stats, statsPanel, storyPanel, ...
        choicePanels, showAllStats, unlockedActivities);

% Skip and study 
else
    [events, stats, showAllStats, currentTime, newUnlock] = ...
        runSkippedLunch(game, events, day, currentTime, subjects, stats, ...
        statsPanel, storyPanel, choicePanels, showAllStats);
end
end

% Runs cafeteria seating, applying meal hunger and any unlocked group bonus.
function [stats, showAllStats, currentTime] = runCafeteriaLunch( ...
    game, day, currentTime, stats, statsPanel, storyPanel, choicePanels, ...
    showAllStats, unlockedActivities)

% Chance scene to lunch room
drawScene(game, lunchRoom());
title("Cafeteria");
set(gca, 'XTick', [], 'YTick', []);

% Check if the player has unlocked any extra seating options
options = "Sit alone";

if any(unlockedActivities == "Club Hangout")
    % Add this option to list
    options(end + 1) = "Sit with your clubmates";
end
if any(unlockedActivities == "Study Group")
    options(end + 1) = "Sit with the study group";
end

% List all of the players seating options
[choice, showAllStats] = getMenuChoice( ...
    game, "Choose where to sit for lunch.", options, stats, day, ...
    currentTime, statsPanel, storyPanel, showAllStats);

% Hold onto their previous stats to show the popup update,
% and the dialogue option
previousStats = stats;
[stats, currentTime] = advanceGameTime(stats, currentTime, 60);
stats.Hunger = min(100, stats.Hunger + 35);
selectedOption = options(choice);

if selectedOption == "Sit alone"
    outcome = "You enjoy a quiet lunch and feel full.";
elseif selectedOption == "Sit with your clubmates"
    stats.Popularity = min(100, stats.Popularity + 4);
    stats.Stress = max(0, stats.Stress - 2);
    outcome = "You enjoy lunch with your clubmates and feel more included.";
else
    stats.Intelligence = min(100, stats.Intelligence + 4);
    stats.Fatigue = min(100, stats.Fatigue + 2);
    outcome = "You eat with the study group and learn something new.";
end

showAllStats = showLunchOutcome(game, stats, day, currentTime, statsPanel, ...
    storyPanel, choicePanels, showAllStats, previousStats, outcome);
end

% If player chooses to skip lunch: 
function [events, stats, showAllStats, currentTime, newUnlock] = ...
    runSkippedLunch(game, events, day, currentTime, subjects, stats, ...
    statsPanel, storyPanel, choicePanels, showAllStats)

newUnlock = "";
drawScene(game, hallway());

title("Hallway");
set(gca, 'XTick', [], 'YTick', []);

set(statsPanel, 'String', statsSummary(stats, day, currentTime, showAllStats));

options = ["Linger in the halls", "Study " + subjects];

[choice, showAllStats] = getMenuChoice( ...
    game, "You skip lunch. Linger in the halls or study before class?", ...
    options, stats, day, currentTime, statsPanel, storyPanel, showAllStats);

% Linger in halls
if choice == 1
    [events, stats, showAllStats, newUnlock] = runEventTurn( ...
        game, hallway(), events, day, currentTime, subjects(3), ...
        "Hallway", stats, statsPanel, storyPanel, choicePanels, showAllStats);
    [stats, currentTime] = advanceGameTime(stats, currentTime, 60);
else
    % Study a subject of their choice
    previousStats = stats;
    subject = subjects(choice - 1);
    stats.(subject) = min(100, stats.(subject) + 5);
    stats.Fatigue = min(100, stats.Fatigue + 8);
    stats.Stress = min(100, stats.Stress + 4);
    [stats, currentTime] = advanceGameTime(stats, currentTime, 60);
    outcome = "You study " + subject + " and make progress.";
    showAllStats = showLunchOutcome(game, stats, day, currentTime, statsPanel, ...
        storyPanel, choicePanels, showAllStats, previousStats, outcome);
end
end

% Shows an action result and the stat differences before returning to the menu.
function showAllStats = showLunchOutcome(game, stats, day, currentTime, statsPanel, ...
    storyPanel, choicePanels, showAllStats, previousStats, outcome)
set(statsPanel, 'String', ...
    statsSummary(stats, day, currentTime, showAllStats, previousStats));
set(storyPanel, 'String', outcome + newline + newline + ...
    "Stats Change: " + describeStatChanges(previousStats, stats));
set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
set(choicePanels(2:3), 'Visible', 'off');
showAllStats = waitForContinue( ...
    game, statsPanel, stats, day, currentTime, showAllStats);
end

% Waits for Continue; 9 switches the side panel between stat views.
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
