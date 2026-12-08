% Clear everything
clear
clc
close all

game = simpleGameEngine('retro_pack.png', 16, 16, 3);

% Start Screen
1
% Walls & Sprites
startScene = ones(12, 16);
startScene(1,:) = 555;
startScene(12,:) = 555;
startScene(6,8) = 243;

drawScene(game, startScene);
hold on

% Text overlayed on top the start-screen
menuText = [
    text(384, 110, 'BLINK!','Color', 'cyan', 'FontSize', 36, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(384, 160, 'Make every day count.','Color', 'white', 'FontSize', 14, 'HorizontalAlignment', 'center');
    text(384, 365, '[1] START GAME', 'Color', 'cyan', 'FontSize', 18, 'HorizontalAlignment', 'center');
    text(384, 435, '[2] EXIT GAME', 'Color', 'white', 'FontSize', 16, 'HorizontalAlignment', 'center')

];


hold off

% Get input from player
choice = getKeyboardInput(game);


if choice ~= '1'
    close all
    clear
    clc
    return

end

delete(menuText);
set(game.my_figure, 'Position', [100, 100, 1300, 950]);

sceneAxes = ancestor(game.my_image, 'axes');
set(sceneAxes, 'Units', 'normalized', 'Position', [0.24, 0.46, 0.75, 0.52]);

% Array holding all stat values
stats = struct(...
    'Health', 100, ...
    'Hunger', 100, ...
    'Fatigue', 0, ...
    'Stress', 0, ...
    'Math', 50, ...
    'English', 50, ...
    'History', 50, ...
    'Science', 50, ...
    'Intelligence', 50, ...
    'Charisma', 50, ...
    'Popularity', 50);

% Initialize starter variables
currentDay = 1;
currentTime = 6 * 60;
showAllStats = false;
totalDays = 5;

% Side panel holding stats
statsPanel = annotation(game.my_figure, 'textbox', [0.025, 0.48, 0.2, 0.46], ...
    'String', statsSummary(stats, currentDay, currentTime, showAllStats), ...
    'FontSize', 12, ...
    'VerticalAlignment', 'middle', ...
    'BackgroundColor', [0.1, 0.1, 0.1], ...
    'Color', 'white', ...
    'EdgeColor', 'white');

% Main panel holding event/story options
annotation(game.my_figure, 'rectangle', [0.025, 0.025, 0.95, 0.43], ...
    'FaceColor', [0.08, 0.08, 0.08], ...
    'Color', 'white');

storyPanel = annotation(game.my_figure, 'textbox', [0.045, 0.18, 0.91, 0.26], ... % New textbox %distance from left, bottom, width, height
    'String', '', ...
    'FontSize', 12, ...
    'VerticalAlignment', 'middle', ...
    'BackgroundColor', [0.15, 0.15, 0.15], ...
    'Color', 'white', ...
    'EdgeColor', 'white');

choicePanels = gobjects(1, 3);
choicePositions = [0.045, 0.055, 0.29, 0.1; ...
    0.355, 0.055, 0.29, 0.1; ...
    0.665, 0.055, 0.29, 0.1];
for i = 1:3
    choicePanels(i) = annotation(game.my_figure, 'textbox', choicePositions(i,:), ...
        'String', '', ...
        'FontSize', 11, ...
        'HorizontalAlignment', 'center', ...
        'VerticalAlignment', 'middle', ...
        'BackgroundColor', [0.15, 0.15, 0.15], ...
        'Color', 'white', ...
        'EdgeColor', 'white', ...
        'Visible', 'off');
end

drawScene(game, homeScene());
title("Home");
tutorialPages = [
    "Welcome! You've stepped into a time machine, and you're back in high school! Think you can make it through another week?";
    "Your goal is to finish with at least a B in Math, English, History, and Science, but you can do better than that.";
    "Keep an eye on Hunger, Stress, and Fatigue while working toward your grades. Hunger drops by 5 each hour you're awake.";
    "Press 9 to switch to Subjects and Skills and check your raw scores in each class.";
    "Each class activity takes 45 minutes and each hallway activity takes 15. School starts at 8:00 AM, and the day ends at 12:00 AM. Plan your time carefully!";
    "At the end of the week, you'll see all your stats and how you did."
];

% Show each tutorial page until the player presses Continue
for i = 1:length(tutorialPages)
    set(storyPanel, 'String', tutorialPages(i));
    set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
    set(choicePanels(2:3), 'Visible', 'off');
    while true
        key = getKeyboardInput(game);
        if key == '9'
            showAllStats = ~showAllStats;
            set(statsPanel, 'String', ...
                statsSummary(stats, currentDay, currentTime, showAllStats));
        elseif key == '1'
            break
        end
    end
end

% Wait for the player to leave home, then advance time from 6 AM to 8 AM
set(storyPanel, 'String', ...
    "You finish getting ready. Press Go to school when you're ready to leave.");
set(choicePanels(1), 'String', "1. Go to school", 'Visible', 'on');
while true
    key = getKeyboardInput(game);
    if key == '9'
        showAllStats = ~showAllStats;
        set(statsPanel, 'String', ...
            statsSummary(stats, currentDay, currentTime, showAllStats));
    elseif key == '1'
        break
    end
end
[stats, currentTime] = advanceGameTime(stats, currentTime, 2 * 60);
set(statsPanel, 'String', ...
    statsSummary(stats, currentDay, currentTime, showAllStats));

% Initialize all the random events that can happen
classEvents = createClassEvents();
hallwayEvents = createSchoolEvents();

% Initialize the names for the subjects
subjects = ["Math", "English", "History", "Science"];

% Complete tutorial or not
firstHallwayVisit = true;
unlockedActivities = strings(1, 0);

% Repeat the school schedule until all five days are complete
while currentDay <= totalDays && stats.Health > 0

    % Start each day with a hallway choice before the first class
    [hallwayEvents, stats, showAllStats, newUnlock] = runHallwayTurn( ...
        game, hallwayEvents, currentDay, currentTime, subjects(1), stats, ...
        statsPanel, storyPanel, choicePanels, showAllStats, firstHallwayVisit);

    if stats.Health <= 0
        break
    end

    % Check if any new activities are unlocked
    if newUnlock ~= ""
        % Update list with the new activity
        unlockedActivities(end + 1) = newUnlock;
    end

    % Advance time 15 mins
    [stats, currentTime] = advanceGameTime(stats, currentTime, 15);
    if stats.Health <= 0
        break
    end
    firstHallwayVisit = false;

    % Run the four subjects in order, updating 
    % stats and time after each one
    for i = 1:length(subjects)

        subject = subjects(i);
        [classEvents, stats, showAllStats, newUnlock] = runEventTurn( ...
            game, classroom(), classEvents, currentDay, currentTime, ...
            subject, "Classroom", stats, statsPanel, storyPanel, ...
            choicePanels, showAllStats);

        if newUnlock ~= ""
            unlockedActivities(end + 1) = newUnlock;
        end

        % Advance time 45 minds
        [stats, currentTime] = advanceGameTime(stats, currentTime, 45);
        if stats.Health <= 0
            break
        end

        % Give the player a one-hour lunch period after the second class
        if i == 2
            [hallwayEvents, stats, showAllStats, currentTime, newUnlock] = ...
                runLunchTurn(game, hallwayEvents, currentDay, currentTime, ...
                subjects, stats, statsPanel, storyPanel, choicePanels, ...
                showAllStats, unlockedActivities);

            if newUnlock ~= ""
                unlockedActivities(end + 1) = newUnlock;
            end

            if stats.Health <= 0
                break
            end

        % Add hallway choices between classes, but not after the last class
        elseif i < length(subjects)

            [hallwayEvents, stats, showAllStats, newUnlock] = runHallwayTurn( ...
                game, hallwayEvents, currentDay, currentTime, ...
                subjects(i + 1), stats, statsPanel, storyPanel, ...
                choicePanels, showAllStats, false);

            if newUnlock ~= ""
                unlockedActivities(end + 1) = newUnlock;
            end

            [stats, currentTime] = advanceGameTime(stats, currentTime, 15);
            if stats.Health <= 0
                break
            end

        end
    end

    if stats.Health <= 0
        break
    end

    % After the last class, call runAfterSchoolTurn for choices at home and
    % load home scene

    [hallwayEvents, stats, showAllStats, currentTime, unlockedActivities] = ...
        runAfterSchoolTurn(game, hallwayEvents, currentDay, currentTime, ...
        subjects, stats, statsPanel, storyPanel, choicePanels, ...
        showAllStats, unlockedActivities);
    [stats, showAllStats, currentTime] = runHomeTurn( ...
        game, currentDay, currentTime, subjects, stats, statsPanel, ...
        storyPanel, choicePanels, showAllStats);

    if stats.Health <= 0
        break
    end

    % Increment current day + set time to 8AM again
    currentDay = currentDay + 1;
    currentTime = 8 * 60;

end

% Show the final grades and stats after the last day
BlinkEnd(game, stats, min(currentDay, totalDays), storyPanel, choicePanels);

clc
clear
close all