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
