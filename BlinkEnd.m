function BlinkEnd(game, stats, finalDay, storyPanel, choicePanels)
scene = ones(12, 16);
scene(1,:) = 555;
scene(12,:) = 555;
scene(6,8) = 243;

drawScene(game, scene);
title("SCHOOL WEEK COMPLETE");

averageGrade = mean([stats.Math, stats.English, stats.History, stats.Science]);
if averageGrade >= 60
    reflection = "You passed your classes. Keep balancing school and well-being.";
else
    reflection = "School was challenging. A steady study plan could help next week.";
end

set(storyPanel, 'String', sprintf([ ...
    'You finished Day %d.\n\n%s\n\n' ...
    'Math: %d | English: %d\nHistory: %d | Science: %d\n\n' ...
    'Health: %d | Stress: %d | Popularity: %d'], ...
    finalDay, char(reflection), stats.Math, stats.English, ...
    stats.History, stats.Science, stats.Health, ...
    stats.Stress, stats.Popularity));
set(choicePanels, 'Visible', 'off');
xlabel("");
end
