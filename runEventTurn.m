function [events, stats] = runEventTurn(game, scene, events, day, place, stats, statsPanel)
event = triggerRandomEvent(events, day);

drawScene(game, scene);
title(place + " - Day " + day);
xlabel(event.Name + " | Press 1 to do it or 2 to skip");

choice = getKeyboardInput(game);
actionTaken = choice == '1';
completed = actionTaken || strcmp(event.Name, "The Group Project") || ...
    strcmp(event.Name, "The Dropped Stack");
stats = applyEvent(event.Name, actionTaken, stats, place);
events = completeEvent(events, event, day, completed);
set(statsPanel, 'String', statsSummary(stats));

drawScene(game, scene);
if completed
    title(event.Name + " - completed");
else
    title(event.Name + " - skipped");
end
pause(1);
end
