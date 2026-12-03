function [events, stats, showAllStats] = runHallwayTurn( ...
    game, events, day, currentTime, nextSubject, stats, ...
    statsPanel, storyPanel, choicePanels, showAllStats, firstVisit)
drawScene(game, hallway());
set(statsPanel, 'String', ...
    statsSummary(stats, day, currentTime, showAllStats));
title("Hallway");
set(gca, 'XTick', [], 'YTick', []);

if firstVisit
    story = "You arrive at school with a few minutes before " + ...
        nextSubject + ". Linger in the halls for a chance at something " + ...
        "interesting, or go straight to class. Either choice takes 15 minutes.";
else
    story = "You can linger in the halls for a chance at an event, or go " + ...
        "straight to " + nextSubject + ". Either choice takes 15 minutes.";
end
set(storyPanel, 'String', story);
set(choicePanels(1), 'String', "1. Linger in the halls", 'Visible', 'on');
set(choicePanels(2), 'String', "2. Go straight to class", 'Visible', 'on');
set(choicePanels(3), 'Visible', 'off');

while true
    key = getKeyboardInput(game);
    if key == '9'
        showAllStats = ~showAllStats;
        set(statsPanel, 'String', ...
            statsSummary(stats, day, currentTime, showAllStats));
    elseif key == '1'
        [events, stats, showAllStats] = runEventTurn( ...
            game, hallway(), events, day, currentTime, nextSubject, ...
            "Hallway", stats, statsPanel, storyPanel, choicePanels, showAllStats);
        break
    elseif key == '2'
        break
    end
end
end
