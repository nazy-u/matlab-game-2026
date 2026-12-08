% Game-end scene

function BlinkEnd(game, stats, finalDay, storyPanel, choicePanels)

scene = ones(12, 16);
scene(1,:) = 555;
scene(12,:) = 555;
scene(6,8) = 243;

% The game is over
drawScene(game, scene);
title("Game Over!");

if stats.Health <= 0
    reflection = "Your health dropped to 0. Game over!";
elseif all([stats.Math, stats.English, stats.History, stats.Science] >= 61)
    reflection = "You earned at least a B in every subject. Great work!";
else
    reflection = "The week is over. Keep working toward a B in every subject.";
end

subjectGrades = [
    "Math: " + letterGrade(stats.Math);
    "English: " + letterGrade(stats.English);
    "History: " + letterGrade(stats.History);
    "Science: " + letterGrade(stats.Science)
];
pages = [
    "You finished Day " + finalDay + "." + newline + newline + ...
    "SUBJECT GRADES" + newline + strjoin(subjectGrades, newline) + ...
    newline + newline + reflection;
    "DAILY STATS" + newline + ...
    "Health: " + stats.Health + newline + ...
    "Hunger: " + stats.Hunger + newline + ...
    "Fatigue: " + stats.Fatigue + newline + ...
    "Stress: " + stats.Stress;
    "SKILLS" + newline + ...
    "Intelligence: " + stats.Intelligence + newline + ...
    "Charisma: " + stats.Charisma + newline + ...
    "Popularity: " + stats.Popularity
];

for i = 1:length(pages)
    set(storyPanel, 'String', pages(i));
    if i < length(pages)
        set(choicePanels(1), 'String', "1. Continue", 'Visible', 'on');
    else
        set(choicePanels(1), 'String', "1. Finish", 'Visible', 'on');
    end
    set(choicePanels(2:3), 'Visible', 'off');

    while true
        key = getKeyboardInput(game);
        if key == '1'
            break
        end
    end
end

set(choicePanels, 'Visible', 'off');

xlabel("");

end

function grade = letterGrade(score)
if score >= 90
    grade = "A";
elseif score >= 61
    grade = "B";
elseif score >= 41
    grade = "C";
else
    grade = "D/F";
end
end
