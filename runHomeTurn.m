% Lets the player study a chosen subject up to three times or sleep
% Returns the updated stats, stats-panel mode, and clock time to main
function [stats, showAllStats, currentTime] = runHomeTurn( ...
    game, day, currentTime, subjects, stats, statsPanel, storyPanel, ...
    choicePanels, showAllStats)
studyCount = 0;

while stats.Health > 0
    drawScene(game, homeScene());
    title("Home");
    set(gca, 'XTick', [], 'YTick', []);
    set(statsPanel, 'String', ...
        statsSummary(stats, day, currentTime, showAllStats));
    set(choicePanels, 'Visible', 'off');

    options = "Sleep";
    if studyCount < 3
        for i = 1:length(subjects)
            options(i + 1) = "Study " + subjects(i);
        end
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
        studySubject = subjects(choice - 1);
        stats.(studySubject) = min(100, stats.(studySubject) + 4);
        stats.Fatigue = min(100, stats.Fatigue + 5);
        stats.Stress = min(100, stats.Stress + 5);
        [stats, currentTime] = advanceGameTime(stats, currentTime, 60);
        studyCount = studyCount + 1;
        if stats.Health <= 0
            break
        end
        outcome = "You study " + studySubject + " and make progress.";
    end

    set(statsPanel, 'String', ...
        statsSummary(stats, day, currentTime, showAllStats, previousStats));
    set(storyPanel, 'String', outcome + newline + newline + ...
        "Stats Change: " + describeStatChanges(previousStats, stats));
    set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
    set(choicePanels(2:3), 'Visible', 'off');
    
    % Wait for player to press continue, but still let them view their
    % stats changes
    showAllStats = waitForContinue(game, statsPanel, stats, day, currentTime, showAllStats);

    if choice == 1
        break
    end
end
end

% Waits for Continue while still allowing the player to switch stat views
function showAllStats = waitForContinue( ...
    game, statsPanel, stats, day, currentTime, showAllStats)
while true
    key = getKeyboardInput(game);
    
    % Switch stats panel to alternative
    if key == '9'
        showAllStats = ~showAllStats;
        set(statsPanel, 'String', ...
            statsSummary(stats, day, currentTime, showAllStats));
    % End the function
    elseif key == '1'
        break
    end
end
end
