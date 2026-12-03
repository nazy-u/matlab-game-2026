function [stats, currentTime] = advanceGameTime(stats, currentTime, minutes)
newTime = currentTime + minutes;
hoursPassed = floor(newTime / 60) - floor(currentTime / 60);
stats.Hunger = max(0, stats.Hunger - 5 * hoursPassed);
currentTime = newTime;
end
