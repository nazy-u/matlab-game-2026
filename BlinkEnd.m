% Game-end scene

function BlinkEnd(game, stats, finalDay, storyPanel, choicePanels)

scene = ones(12, 16);
scene(1,:) = 555;
scene(12,:) = 555;
scene(6,8) = 243;

% The game is over
drawScene(game, scene);
title("Game Over!");

% Check the average grade, if average > B-, good, otherwise, bad
averageGrade = mean([stats.Math, stats.English, stats.History, stats.Science]);
if averageGrade >= 70
    reflection = "You passed all your classes with flying colors!";
else
    reflection = "School can be challenging. Try again to get a better score!";
end

% One long string with variables sprinkled into it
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
