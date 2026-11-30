clear
clc
%close all


%% Guide to Stats

% Daily Stats:
% -----------------
% Stamina : 100/100
% Health : 100/100
% Hunger : 100/100
% Fatigue : 0/100
% Stress : 0/100

% School Stats:
% -----------------
% Ranks: A [100]
%        B (100,80]
%        C (80, 60]
%        D (60, 40]
%        F (40, 0]
% -----------------
% Subjects:
% -----------------
% Math
% English
% Science
% History

% Cumulative Stats:
% -----------------
% Ranks: S [100,95]
%        A (85,75]
%        B (75, 60]
%        C (60, 40]
%        D (40, 0]
% -----------------
% Strength: D
% Dexterity: D
% Intelligence: D
% Charisma: D
% Popularity: D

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

% Test for getGrade & getRank:
%{
statsSchool("Math") = 40;
statsCumulative("Strength") = 75;

test1 = getGrade(statsSchool("Math"));
test2 = getRank(statsCumulative("Strength"));

disp(test1)
disp(test2)
%}

% Test for statsDaily:
%{
disp("Stamina: "+statsDaily("Stamina") + "/100")
disp("Health: "+statsDaily("Health") + "/100")
disp("Fatigue: "+statsDaily("Fatigue") + "/100")
disp("Stress: "+statsDaily("Stress") + "/100")
disp("-----------------")
%}


%% Guide to Events

% Indicators:
% (0/#): How many times the event can be 'completed' in a run.
% (Completion only counts when completed fully/reward is fulfilled)
% Not having this indicator means there is no limit.
% 
% A: This event can happen multiple times a day
% D: This event can happen once every day
% W: This event can happen once every week
% 
% H: This event cannot be ignored/ran away from until completed
% T: This event triggers/unlocks events/activities after completion
% 

% Rarity of Events:
% C - Common - Regular events, can be triggered anytime
% R - Rare - Occurs less commonly, but can be triggered anytime
% S - Secret - Has prerequisites that needs to be fulfilled before being
% triggered
% 

% School (w/o Classes):
% -----------------
% These events occur outside of the classroom,
% and are not tied to any specific subject.
% 
%
% Nothing Happens(A, C) - The player waits between classes, and nothing happens. 
% 
% The Lost Item(0/3, W, C) - The player finds a lost item, and can either
% turn it into the front office or keep it for themselves. 
% Returning gives +3 popularity, keeping gives +15$ at cost of +5 stress.
% 
% The Lost Assignment(0/3, W, C) - The player finds a lost assignment for 
% one of their subjects, they can either keep it for +3 in that subject at
% cost of +3 stress, or return it for +3 popularity.
% 
% The Jammed Locker(0/3, D, C) - A panicked student is trying to get into
% their locker before the bell rings, if the player has strength C
% or greater, they can open the locker and gain +3 popularity.
% 
% The Lucky Vending Machine(0/3, D, C) - A vending machine has a
% out-of-service sign, but there is a snack sticking out from the coils. 
% If the player kicks the machine, they get a snack, but risk being caught
%  by a teacher +10 Hunger, +3 Stress
% 
% The Dropped Stack(0/3, W, C) - Player bumps into a student,
% who drops the things they were carrying. The player
% has the choice to read a secret gossip note they dropped,
% or return everything for a +3 to popularity. Reading the note can either
% yield answers to an upcoming quiz (+5 in that subject, -3 popularity) or 
% 
% The Wandering Kitten(0/1, W, R, T) - The player hears a faint meow from the 
% courtyard, and can choose to investigate further. Doing so will
% uncover the Kitten NPC, which the player can visit between classes 
% to reduce stress & fatigue by -5 at the cost of -5 hunger.
% 
% The Desperate Club Leader(0/1, W, R, T) - A desperate club leader corners the
% player, and begs them to join their club to prevent it from being shut
% down. Joining unlocks the Club Hangout option after school.
% 

% Street:
% -----------------
% 
% 
% Home:
% 
% Park:
% 
% Gym:
% 
% Club Hangout(S, D): 
% Attending the club gives +5 popularity, +5 fatigue.

%{
% Step 1: Run createSchoolEvents() ONCE at the start of a new game to build your event list
schoolEvents = createSchoolEvents();
currentDay = 1;

% 1. Roll an event
event = triggerRandomEvent(schoolEvents, currentDay);

% 2. Run your event choices/story here...
completedFully = true; % Set to false if player ran away or failed stat check

% 3. Save the updated counters and unlock any triggered secret events
schoolEvents = completeEvent(schoolEvents, event, currentDay, completedFully);

% Display what happened
disp("Event triggered: " + event.Name);
%}

% Test: simulate the first 30 days
rng(5);   % fixed seed so results are repeatable; delete this line to get different runs each time

schoolEvents = createSchoolEvents();
numDays = 30;
dayLog = strings(1, numDays);   % which event happened each day

for currentDay = 1:numDays
    % 1. Roll an event
    event = triggerRandomEvent(schoolEvents, currentDay);

    % 2. Pretend the player completes it 70% of the time
    completedFully = rand < 0.7;

    % 3. Save the updated counters and unlock any triggered events
    schoolEvents = completeEvent(schoolEvents, event, currentDay, completedFully);

    dayLog(currentDay) = event.Name;
    if completedFully
        result = "completed";
    else
        result = "ran away";
    end
    disp("Day " + currentDay + ": " + event.Name + " (" + result + ")");
end

% Summary of final state
disp(" ");
disp("--- Final state ---");
for i = 1:numel(schoolEvents)
    ev = schoolEvents(i);
    fprintf("%-28s completed %d/%g | last day %g | unlocked: %d\n", ...
        ev.Name, ev.TimesCompleted, ev.MaxCompletions, ev.LastTriggeredDay, ev.Unlocked);
end

% Rule checks
disp(" ");
disp("--- Checks ---");
allPassed = true;
for i = 1:numel(schoolEvents)
    ev = schoolEvents(i);
    daysTriggered = find(dayLog == ev.Name);

    % Cooldown check: gaps between occurrences must meet the frequency
    switch ev.Freq
        case Frequency.Daily,  minGap = 1;
        case Frequency.Weekly, minGap = 7;
        otherwise,             minGap = 0;
    end
    
    if any(diff(daysTriggered) < minGap)
        disp("FAIL: " + ev.Name + " triggered before its cooldown ended");
        allPassed = false;
    end

    % Completion limit check
    if ev.TimesCompleted > ev.MaxCompletions
        disp("FAIL: " + ev.Name + " exceeded MaxCompletions");
        allPassed = false;
    end

    % Locked event check: a locked event should never have been triggered
    if ~ev.Unlocked && ~isempty(daysTriggered)
        disp("FAIL: " + ev.Name + " triggered while locked");
        allPassed = false;
    end
end
if allPassed
    disp("All checks passed.");
end