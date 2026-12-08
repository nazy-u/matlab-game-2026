% Runs the evening hallway/activity loop and returns its updated game state
% Input: unlocked activities
% Output: New unlocks/stat changes
function [events, stats, showAllStats, currentTime, unlockedActivities] = ...
    runAfterSchoolTurn(game, events, day, currentTime, subjects, stats, ...
    statsPanel, storyPanel, choicePanels, showAllStats, unlockedActivities)

% Set closing time to 2 hours from now
closingTime = currentTime + 120;

% Track activities used tonight so each unlocked activity is offered once
completedActivities = strings(1, 0);

% If player just left w/out completing everything
wentHomeEarly = false;

while currentTime < closingTime && stats.Health > 0

    drawScene(game, hallway());
    title("Hallway");
    set(gca, 'XTick', [], 'YTick', []);

    set(statsPanel, 'String', statsSummary(stats, day, currentTime, showAllStats));
    set(choicePanels, 'Visible', 'off');

    availableActivities = unlockedActivities( ...
        ~ismember(unlockedActivities, completedActivities));

    % Does not offer an activity if there is not a full hour left to finish it
    if closingTime - currentTime < 60
        availableActivities = strings(1, 0);
    end
    options = ["Head home", "Linger in the halls", availableActivities];
    [choice, showAllStats] = getMenuChoice( ...
        game, "School is done for the day, everyone is heading home. " + ...
        "Afterschool activities start soon.", options, stats, day, ...
        currentTime, statsPanel, storyPanel, showAllStats);

    if choice == 1
        wentHomeEarly = true;
        break
    elseif choice == 2

        % Lingering triggers a hallway event and costs 15 mins
        nextSubject = lowestSubject(stats, subjects);

        [events, stats, showAllStats, newUnlock] = runEventTurn( ...
            game, hallway(), events, day, currentTime, nextSubject, ...
            "Hallway", stats, statsPanel, storyPanel, choicePanels, showAllStats);

        % Add new unlocks to list
        if newUnlock ~= "" && ~any(unlockedActivities == newUnlock)
            unlockedActivities(end + 1) = newUnlock;
        end
        [stats, currentTime] = advanceGameTime(stats, currentTime, 15);
        if stats.Health <= 0
            break
        end
    else
        % The remaining menu numbers select an unlocked activity
        activity = availableActivities(choice - 2);
        previousStats = stats;
        [stats, outcome] = applyAfterSchoolActivity( ...
            activity, stats, subjects);
        completedActivities(end + 1) = activity;
        [stats, currentTime] = advanceGameTime(stats, currentTime, 60);
        if stats.Health <= 0
            break
        end

        % Draw classroom scene with the chosen activity
        drawScene(game, classroom());
        title(activity);
        set(gca, 'XTick', [], 'YTick', []);


        set(statsPanel, 'String', ...
            statsSummary(stats, day, currentTime, showAllStats, previousStats));

        set(storyPanel, 'String', activity + newline + newline + outcome + ...
            newline + newline + "Stats Change: " + ...
            describeStatChanges(previousStats, stats));
        
        % Wait for player to pick continue
        showContinueChoice(choicePanels);
       
        showAllStats = waitForContinue( ...
            game, statsPanel, stats, day, currentTime, showAllStats);
    end
end

% After leaving or closing time, send the player home to choose sleep/study
if stats.Health > 0
    drawScene(game, homeScene());

    title("Home");
    set(gca, 'XTick', [], 'YTick', []);
    set(statsPanel, 'String', ...
        statsSummary(stats, day, currentTime, showAllStats));

    % Check if the player left early, or got kicked out
    if wentHomeEarly
        story = "You head home for the evening.";
    else
        story = "The school is closed for the night. You head home.";
    end
    set(storyPanel, 'String', story);
    set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
    set(choicePanels(2:3), 'Visible', 'off');
    showAllStats = waitForContinue( ...
        game, statsPanel, stats, day, currentTime, showAllStats);
end
end

% Changes stats based on the outcome of their activities
function [stats, outcome] = applyAfterSchoolActivity(activity, stats, subjects)
if activity == "Study Group"
    subject = lowestSubject(stats, subjects);
    stats.(subject) = min(100, stats.(subject) + 4);
    stats.Intelligence = min(100, stats.Intelligence + 4);
    stats.Fatigue = min(100, stats.Fatigue + 8);
    stats.Stress = min(100, stats.Stress + 2);
    outcome = "You review class notes with the group and learn more in " + ...
        subject + ".";

elseif activity == "Kitten Care"
    stats.Charisma = min(100, stats.Charisma + 7);
    stats.Fatigue = min(100, stats.Fatigue + 4);
    stats.Stress = max(0, stats.Stress - 12);
    outcome = "You help care for the kitten and leave feeling calmer.";

elseif activity == "Club Hangout"
    stats.Popularity = min(100, stats.Popularity + 7);
    stats.Charisma = min(100, stats.Charisma + 3);
    stats.Fatigue = min(100, stats.Fatigue + 8);
    stats.Stress = max(0, stats.Stress - 10);
    outcome = "You spend time with the club and get to know everyone better.";


end
end

% Finds which subject currently has the smallest grade, and increase
% that one only
function subject = lowestSubject(stats, subjects)
values = zeros(1, length(subjects));
for i = 1:length(subjects)
    values(i) = stats.(subjects(i));
end
[~, index] = min(values);
subject = subjects(index);
end

% Displays the Continue option after an activity
function showContinueChoice(choicePanels)
set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
set(choicePanels(2:3), 'Visible', 'off');
end

% Waits for Continue and keeps the stats-panel toggle available.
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
