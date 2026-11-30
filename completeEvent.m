% Updates the event list after a random event has been played.
% Always records the day the event happened. If the player fully
% completed it, also counts the completion and unlocks any event
% listed in UnlocksNext
%
% @param events         Struct array of all the events
% @param chosenEvent    The event that was triggered
% @param currentDay     The current day number
% @param completedFully True if the player completed the event, false if
%                       they ran away or failed

function events = completeEvent(events, chosenEvent, currentDay, completedFully)

% Find the triggered event in the corresponding struct
idx = find([events.Name] == chosenEvent.Name, 1);

% Record the day it happened in LastTriggeredDay
events(idx).LastTriggeredDay = currentDay;

% Only count for TimesCompleted and UnlocksNext if fully completed
if completedFully
    events(idx).TimesCompleted = events(idx).TimesCompleted + 1;

    % Check if this event unlocks any other event
    if events(idx).UnlocksNext ~= ""
        targetIdx = find([events.Name] == events(idx).UnlocksNext, 1);
        if ~isempty(targetIdx)
            events(targetIdx).Unlocked = true;
        end
    end
end
end
