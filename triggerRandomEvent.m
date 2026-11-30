% Trigger a random event occurrence from a given struct of events,
% and rolls a random rarity to pick from that struct.
% This function does not handle completion, because the player could
% choose to run away from the event, avoiding a cool down.
%
% @param events         expects a struct array with fields
%                       for: 
%                       TimesCompleted, MaxCompletions, Unlocked, 
%                       LastTriggeredDay, and Frequency
% @param currentDay     The current day number

function chosenEvent = triggerRandomEvent(events, currentDay)

% Find which events are currently allowed to happen
isEligible = false(size(events));

for i = 1:numel(events)
    ev = events(i);

    % Check if unlocked and under completion limit (0/#)
    hasCompletionsLeft = ev.TimesCompleted < ev.MaxCompletions;
    if ~ev.Unlocked || ~hasCompletionsLeft
        continue;
    end

    % Check cooldown based on Frequency enum (A, D, W)
    daysSinceLast = currentDay - ev.LastTriggeredDay;
    switch ev.Freq
        case Frequency.Anytime
            isEligible(i) = true;
        case Frequency.Daily
            isEligible(i) = (daysSinceLast >= 1);
        case Frequency.Weekly
            isEligible(i) = (daysSinceLast >= 7);
    end
end

validEvents = events(isEligible);

% Pick a rarity from Rarities.m with weighted odds
availableRarities = unique([validEvents.Rarity]);
weights = zeros(size(availableRarities));

for i = 1:numel(availableRarities)
    switch availableRarities(i)
        case Rarity.Common, weights(i) = 0.75;
        case Rarity.Rare,   weights(i) = 0.20;
        case Rarity.Secret, weights(i) = 0.05;
    end
end

% Turn weights into 0-to-1 drop ranges and pick a rarity
edges = [0, cumsum(weights) / sum(weights)];
rolledRarity = availableRarities(discretize(rand, edges));

% Pick one random event from the rolled rarity pool
pool = validEvents([validEvents.Rarity] == rolledRarity);
chosenEvent = pool(randi(numel(pool)));
end
