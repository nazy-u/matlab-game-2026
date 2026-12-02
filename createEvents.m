% Creates the event data used by the game.
function events = createEvents()
events = [
    makeEvent("Nothing Happens", Rarity.Common, Frequency.Anytime, Inf);
    makeEvent("The Lost Item", Rarity.Common, Frequency.Daily, 3);
    makeEvent("The Lucky Vending Machine", Rarity.Common, Frequency.Daily, 3);
    makeEvent("The Jammed Locker", Rarity.Common, Frequency.Daily, 3);
    makeEvent("The Wandering Kitten", Rarity.Rare, Frequency.Once, 1)
];
end

function event = makeEvent(name, rarity, frequency, maxCompletions)

event.Name = name;
event.Rarity = rarity;
event.Frequency = frequency;
event.MaxCompletions = maxCompletions;
event.LastTriggeredDay = -Inf;
event.TimesCompleted = 0;

end
