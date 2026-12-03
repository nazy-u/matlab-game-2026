% Increment the time
function [stats, currentTime] = advanceGameTime(stats, currentTime, minutes)
newTime = currentTime + minutes;

% increment hours every 60 minutes
hoursPassed = floor(newTime / 60) - floor(currentTime / 60);

% Drop hunger stat by 5 every hour
stats.Hunger = max(0, stats.Hunger - 5 * hoursPassed);

currentTime = newTime;
end
