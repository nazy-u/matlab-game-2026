function [events, stats, showAllStats, currentTime, unlockedActivities] = ...
    runAfterSchoolTurn(game, events, day, currentTime, subjects, stats, ...
    statsPanel, storyPanel, choicePanels, showAllStats, unlockedActivities)
closingTime = currentTime + 120;
completedActivities = strings(1, 0);
wentHomeEarly = false;

while currentTime < closingTime
    drawScene(game, hallway());
    title("Hallway");
    set(gca, 'XTick', [], 'YTick', []);
    set(statsPanel, 'String', ...
        statsSummary(stats, day, currentTime, showAllStats));
    set(choicePanels, 'Visible', 'off');

    availableActivities = unlockedActivities( ...
        ~ismember(unlockedActivities, completedActivities));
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
        nextSubject = lowestSubject(stats, subjects);
        [events, stats, showAllStats, newUnlock] = runEventTurn( ...
            game, hallway(), events, day, currentTime, nextSubject, ...
            "Hallway", stats, statsPanel, storyPanel, choicePanels, showAllStats);
        if newUnlock ~= "" && ~any(unlockedActivities == newUnlock)
            unlockedActivities(end + 1) = newUnlock;
        end
        [stats, currentTime] = advanceGameTime(stats, currentTime, 15);
    else
        activity = availableActivities(choice - 2);
        previousStats = stats;
        [stats, outcome] = applyAfterSchoolActivity( ...
            activity, stats, subjects);
        completedActivities(end + 1) = activity;
        [stats, currentTime] = advanceGameTime(stats, currentTime, 60);

        drawScene(game, classroom());
        title(activity);
        set(gca, 'XTick', [], 'YTick', []);
        set(statsPanel, 'String', ...
            statsSummary(stats, day, currentTime, showAllStats, previousStats));
        set(storyPanel, 'String', activity + newline + newline + outcome + ...
            newline + newline + "Stats Change: " + ...
            describeStatChanges(previousStats, stats));
        showContinueChoice(choicePanels);
        showAllStats = waitForContinue( ...
            game, statsPanel, stats, day, currentTime, showAllStats);
    end
end

drawScene(game, homeScene());
title("Home");
set(gca, 'XTick', [], 'YTick', []);
set(statsPanel, 'String', ...
    statsSummary(stats, day, currentTime, showAllStats));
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

function [stats, outcome] = applyAfterSchoolActivity(activity, stats, subjects)
if activity == "Study Group"
    subject = lowestSubject(stats, subjects);
    stats.(subject) = min(100, stats.(subject) + 3);
    stats.Fatigue = min(100, stats.Fatigue + 5);
    outcome = "You review class notes with the group and learn more in " + ...
        subject + ".";
elseif activity == "Kitten Care"
    stats.Charisma = min(100, stats.Charisma + 5);
    stats.Fatigue = min(100, stats.Fatigue + 5);
    stats.Stress = max(0, stats.Stress - 5);
    outcome = "You help care for the kitten and leave feeling calmer.";
elseif activity == "Club Hangout"
    stats.Popularity = min(100, stats.Popularity + 5);
    stats.Fatigue = min(100, stats.Fatigue + 5);
    stats.Stress = max(0, stats.Stress - 5);
    outcome = "You spend time with the club and get to know everyone better.";
else
    error('No after-school activity is defined for "%s".', activity);
end
end

function subject = lowestSubject(stats, subjects)
values = zeros(1, length(subjects));
for i = 1:length(subjects)
    values(i) = stats.(subjects(i));
end
[~, index] = min(values);
subject = subjects(index);
end

function showContinueChoice(choicePanels)
set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
set(choicePanels(2:3), 'Visible', 'off');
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
