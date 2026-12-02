clear
clc
close all

game = simpleGameEngine('retro_pack.png', 16, 16, 3);

stats = struct(...
    'Health', 80, ...
    'Hunger', 100, ...
    'Fatigue', 20, ...
    'Stress', 30, ...
    'Grade', 70, ...
    'Intelligence', 50, ...
    'Charisma', 50, ...
    'Popularity', 50);

events = createEvents();
scene = ones(10, 15);
scene(1,:) = 555;
scene(10,:) = 555;
scene(5,8) = 243;

for day = 1:5
    drawScene(game, scene);
    title("Day " + day);
    xlabel("Press 1 to handle today's event, or 2 to skip");

    event = triggerRandomEvent(events, day);
    title(event.Name);

    choice = getKeyboardInput(game);
    if choice == '1'
        stats = applyEvent(event.Name, true, stats);
        events = completeEvent(events, event, day, true);
        feedback = "Event completed";
    else
        stats = applyEvent(event.Name, false, stats);
        events = completeEvent(events, event, day, false);
        feedback = "Event skipped";
    end

    drawScene(game, scene);
    title(feedback);
    xlabel(statsSummary(stats));
end
