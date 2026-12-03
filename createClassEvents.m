% Array to hold all the random events that can happen within a classroom

function events = createClassEvents()
events = [
    makeEvent("Nothing Happens", ... % Name of the event
        "The teacher turns to the board. How do you spend the class?", ... % Initial dialogues here
        Rarity.Common, Frequency.Anytime, Inf, ... % How common, how frequent 
        "Focus on class", "Daydream", "Wait"); % The players options

    makeEvent("The Pop Quiz", ...
        "The teacher announces a pop quiz. You can focus hard or take it easy.", ...
        Rarity.Common, Frequency.Anytime, 3, ...
        "Focus on the quiz", "Try to relax");

    makeEvent("Nodding Off", ...
        "Your eyelids feel heavy as the lesson continues.", ...
        Rarity.Common, Frequency.Anytime, Inf, ...
        "Stay awake", "Take a nap");

    makeEvent("The Group Project", ...
        "Your project partner has not done their share of the work.", ...
        Rarity.Common, Frequency.Daily, 3, ...
        "Confront your partner", "Do the work yourself", "Run away");

    makeEvent("The Surprise Presentation", ...
        "The teacher calls you to the front to present without warning.", ...
        Rarity.Rare, Frequency.Anytime, 2, ...
        "Give the presentation", "Skip");

    makeEvent("The Struggling Classmate", ...
        "A classmate asks for help understanding today's lesson.", ...
        Rarity.Rare, Frequency.Once, 1, ...
        "Help them", "Skip")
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
