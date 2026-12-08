% Increment the time
function [stats, currentTime] = advanceGameTime(stats, currentTime, minutes)
newTime = currentTime + minutes;

% increment hours every 60 minutes
hoursPassed = floor(newTime / 60) - floor(currentTime / 60);

% Drop hunger stat by 5 every hour
stats.Hunger = max(0, stats.Hunger - 5 * hoursPassed);

% Poor health needs reduce health only for hours that have passed.
if hoursPassed > 0 && ...
        (stats.Hunger < 50 || stats.Fatigue >= 50 || stats.Stress >= 50)
    stats.Health = max(0, stats.Health - 5 * hoursPassed);
end

currentTime = newTime;

