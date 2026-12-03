function [stats, showAllStats, currentTime] = runHomeTurn( ...
    game, day, currentTime, subjects, stats, statsPanel, storyPanel, ...
    choicePanels, showAllStats)
studyCount = 0;

while true
    drawScene(game, homeScene());
    title("Home");
    set(gca, 'XTick', [], 'YTick', []);
    set(statsPanel, 'String', ...
        statsSummary(stats, day, currentTime, showAllStats));
    set(choicePanels, 'Visible', 'off');

    studySubject = lowestSubject(stats, subjects);
    options = "Sleep";
    if studyCount < 3
        options(2) = "Study " + studySubject;
    end
    [choice, showAllStats] = getMenuChoice( ...
        game, "You're home for the night. What would you like to do?", ...
        options, stats, day, currentTime, statsPanel, storyPanel, showAllStats);

    previousStats = stats;
    if choice == 1
        stats.Fatigue = max(0, stats.Fatigue - 30);
        stats.Stress = max(0, stats.Stress - 20);
        currentTime = 24 * 60;
        outcome = "You get a full night's sleep and feel more rested.";
    else
        stats.(studySubject) = min(100, stats.(studySubject) + 3);
        stats.Fatigue = min(100, stats.Fatigue + 5);
        currentTime = currentTime + 60;
        studyCount = studyCount + 1;
        outcome = "You study " + studySubject + " and make progress.";
    end

    set(statsPanel, 'String', ...
        statsSummary(stats, day, currentTime, showAllStats, previousStats));
    set(storyPanel, 'String', outcome + newline + newline + ...
        "Stats Change: " + describeStatChanges(previousStats, stats));
    set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
    set(choicePanels(2:3), 'Visible', 'off');
    showAllStats = waitForContinue( ...
        game, statsPanel, stats, day, currentTime, showAllStats);

    if choice == 1
        break
    end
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
