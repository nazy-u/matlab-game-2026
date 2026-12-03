% Game-end scene

function BlinkEnd(game, stats, finalDay, storyPanel, choicePanels)

scene = ones(12, 16);
scene(1,:) = 555;
scene(12,:) = 555;
scene(6,8) = 243;

% The game is over
drawScene(game, scene);
title("Game Over!");

if all([stats.Math, stats.English, stats.History, stats.Science] >= 61)
    reflection = "You earned at least a B in every subject. Great work!";
else
    reflection = "The week is over. Keep working toward a B in every subject.";
end

set(storyPanel, 'String', sprintf([ ...
    'You finished Day %d.\n\n%s\n\n' ...
    'SUBJECT GRADES\nMath: %g | English: %g\nHistory: %g | Science: %g\n\n' ...
    'DAILY STATS\nHealth: %g | Hunger: %g\nFatigue: %g | Stress: %g\n\n' ...
    'SKILLS\nIntelligence: %g | Charisma: %g\nPopularity: %g'], ...
    finalDay, char(reflection), stats.Math, stats.English, ...
    stats.History, stats.Science, stats.Health, stats.Hunger, ...
    stats.Fatigue, stats.Stress, stats.Intelligence, ...
    stats.Charisma, stats.Popularity));

set(choicePanels, 'Visible', 'off');

xlabel("");

end
