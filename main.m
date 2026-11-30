clc
clear

% Returns the players grade in a class, 
% @param score - raw score in a subject

function letter = getGrade(score)

edges = [0, 40, 60, 80, 99.9999, 100]; 
grades = ["F", "D", "C", "B", "A"];

% Groups grades into 'bins' with edges, calling the function with a number
% returns the corresponding bin.
letter = grades(discretize(score, edges));

end


% Returns the players rank in a cumulative stat, 
% @param score - raw score for a stat

function letter = getRank(score)

edges = [0, 40, 60, 75, 85, 95]; 
grades = ["D", "C", "B", "A", "S"];

letter = grades(discretize(score, edges));

end

% Dictionaries for Stats:
statsDaily = dictionary("Stamina", 100, "Health", 100, "Hunger", 100,"Fatigue", 0, "Stress", 0);
subjects = ["Math", "English", "Science", "History"];
statsSchool = dictionary(subjects,0);
skills = ["Strength", "Dexterity", "Intelligence", "Charisma", "Popularity"];
statsCumulative = dictionary(skills, 0);