% Chooses an eligible event for the current day.
function chosenEvent = triggerRandomEvent(events, currentDay)
eligible = false(size(events));

for i = 1:length(events)
    if events(i).TimesCompleted >= events(i).MaxCompletions
        continue
    end

    daysSinceLast = currentDay - events(i).LastTriggeredDay;
    switch events(i).Frequency
        case Frequency.Anytime
            eligible(i) = true;
        case Frequency.Daily
            eligible(i) = daysSinceLast >= 1;
        case Frequency.Once
            eligible(i) = isinf(events(i).LastTriggeredDay);
    end
end

validEvents = events(eligible);
if isempty(validEvents)
    chosenEvent = makeFallbackEvent();
    return
end

if rand < 0.75
    pool = validEvents([validEvents.Rarity] == Rarity.Common);
else
    pool = validEvents([validEvents.Rarity] == Rarity.Rare);
end

if isempty(pool)
    pool = validEvents;
end

chosenEvent = pool(randi(length(pool)));
end

function event = makeFallbackEvent()
event.Name = "Nothing Happens";
event.Story = "Nothing happens.";
event.Choice1 = "Wait";
event.Choice2 = "Skip";
event.Choice3 = "";
event.Rarity = Rarity.Common;
event.Frequency = Frequency.Anytime;
event.MaxCompletions = Inf;
event.LastTriggeredDay = -Inf;
event.TimesCompleted = 0;
end
