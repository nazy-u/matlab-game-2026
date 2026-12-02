% Updates an event after the player completes or skips it.
function events = completeEvent(events, chosenEvent, currentDay, completedFully)
idx = find(strcmp([events.Name], chosenEvent.Name), 1);
if isempty(idx)
    return
end

events(idx).LastTriggeredDay = currentDay;
if completedFully
    events(idx).TimesCompleted = events(idx).TimesCompleted + 1;
end
