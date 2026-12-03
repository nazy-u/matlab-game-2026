% Calculates how much of a bonus % chance you get when doing an event
% Based on your grade in a subject

% Input: 
% stats: Your actual stats in each subject 
% statNames: the names of those subjects

% Output: 
% chance: Probability of succeeding in the event
% ranks: converts your stats in each subject into a letter grade

function [chance, ranks] = eventSuccessChance(stats, statNames)

% Initializes your success bonus
bonus = 0;

% Array to hold letter grade in each subject
ranks = strings(1, length(statNames));

for i = 1:length(statNames)
    
    
    statName = char(statNames(i));
    score = stats.(statName);

    isSchoolGrade = any(string(statName) == ["Math", "English", "History", "Science"]);
    if isSchoolGrade
        if score >= 81
            bonus = bonus + 50;
            ranks(i) = "A";
           
        elseif score >= 61
            bonus = bonus + 25;
            ranks(i) = "B";

        elseif score >= 41
            bonus = bonus + 0;
            ranks(i) = "C";

        else
            bonus = bonus - 10;
            ranks(i) = "D/F";

        end
    elseif score >= 75
        bonus = bonus + 50;
        ranks(i) = "A";

    elseif score >= 60
        bonus = bonus + 25;
        ranks(i) = "B";

    elseif score >= 40
        bonus = bonus + 0;
        ranks(i) = "C";

    else
        bonus = bonus - 10;
        ranks(i) = "D";

    end
end

averageBonus = bonus / length(statNames);
chance = min(1, max(0, 0.5 + averageBonus / 100));
end
