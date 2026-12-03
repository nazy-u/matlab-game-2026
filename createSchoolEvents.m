% Array to hold all the random events that can happen within the halls

function events = createSchoolEvents()
events = [
    makeEvent("Nothing Happens", ... % Name of the event
        "The bell has not rung yet. You have a moment in the hallway.", ... % Initial dialogues here
        Rarity.Common, Frequency.Anytime, Inf, ... % How common, how frequent 
        "Wait", "Take a breather"); % The players options

    makeEvent("The Lost Item", ...
        "You spot a wallet on the floor near the lockers.", ...
        Rarity.Common, Frequency.Daily, 3, ...
        "Turn it in", "Keep it", "Walk away");

    makeEvent("The Lost Assignment", ...
        "You find an assignment someone dropped in the hallway.", ...
        Rarity.Common, Frequency.Daily, 3, ...
        "Keep it for reference", "Return it");

    makeEvent("The Jammed Locker", ...
        "A student struggles with a locker jammed shut before the bell.", ...
        Rarity.Common, Frequency.Daily, 3, ...
        "Help open it", "Keep walking");

    makeEvent("The Lucky Vending Machine", ...
        "A snack is stuck in the vending machine. A teacher is nearby.", ...
        Rarity.Common, Frequency.Daily, 3, ...
        "Kick the machine", "Leave it alone");

    makeEvent("The Dropped Stack", ...
        "A student drops their books. A folded note falls out.", ...
        Rarity.Common, Frequency.Daily, 3, ...
        "Read the note", "Return everything");

    makeEvent("The Wandering Kitten", ...
        "You hear a faint meow coming from the courtyard.", ...
        Rarity.Rare, Frequency.Once, 1, ...
        "Investigate", "Keep walking");

    makeEvent("The Desperate Club Leader", ...
        "A club leader asks you to join before the club gets shut down.", ...
        Rarity.Rare, Frequency.Once, 1, ...
        "Join the club", "Decline")
];
end

% Constructor for holding all the important 
% variables associated with each event

% Instead of manually creating variables for name, story, etc,
% call this function on every event to automatically assign variables
% to each important stat
function event = makeEvent(name, story, rarity, frequency, maxCompletions, choice1, choice2, choice3)

% How many of the inputs were provided
if nargin < 8
    choice3 = ""; % If no input 3, make it blank
end

event.Name = name;
event.Story = story;
event.Choice1 = choice1;
event.Choice2 = choice2;
event.Choice3 = choice3;
event.Rarity = rarity;
event.Frequency = frequency;
event.MaxCompletions = maxCompletions;
event.LastTriggeredDay = -Inf;
event.TimesCompleted = 0;

end
