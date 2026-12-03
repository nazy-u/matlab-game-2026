% Shows the hallway choice; returns event changes and any newly unlocked activity.
% firstVisit selects the introductory dialogue shown only on the first arrival.
function [events, stats, showAllStats, newUnlock] = runHallwayTurn( ...
    game, events, day, currentTime, nextSubject, stats, ...
    statsPanel, storyPanel, choicePanels, showAllStats, firstVisit)
newUnlock = "";
drawScene(game, hallway());
set(statsPanel, 'String', ...
    statsSummary(stats, day, currentTime, showAllStats));
title("Hallway");
set(gca, 'XTick', [], 'YTick', []);

if firstVisit
    story = "You arrive at school with a few minutes before " + ...
        nextSubject + ". Take a look around the halls for a bit, or " + ...
        "head straight to class.";
else
    story = "Take a look around the halls for a bit, or " + ...
        "head straight to " + nextSubject + ".";
end
set(storyPanel, 'String', story);
set(choicePanels(1), 'String', "1. Linger in the halls", 'Visible', 'on');
set(choicePanels(2), 'String', "2. Go straight to class", 'Visible', 'on');
set(choicePanels(3), 'Visible', 'off');

% Waits for option picked while still allowing the player to switch stat views
while true
    key = getKeyboardInput(game);
    
    % Switch stats panel to alternative
    if key == '9'
        showAllStats = ~showAllStats;
        set(statsPanel, 'String', ...
            statsSummary(stats, day, currentTime, showAllStats));
    % Run random hallway event
    elseif key == '1'
        [events, stats, showAllStats, newUnlock] = runEventTurn( ...
            game, hallway(), events, day, currentTime, nextSubject, ...
            "Hallway", stats, statsPanel, storyPanel, choicePanels, showAllStats);
        break
        % End the hallway turn
    elseif key == '2'
        break
    end
end
end
