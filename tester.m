clear
clc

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

% Test for triggerRandomEvent & createSchoolEvents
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



% Simulate the first 30 days
rng(1);   % fixed seed so results are repeatable; delete this line to get different runs each time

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