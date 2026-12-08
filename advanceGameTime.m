% Increment the time
function [stats, currentTime] = advanceGameTime(stats, currentTime, minutes)
newTime = currentTime + minutes;

% increment hours every 60 minutes
hoursPassed = floor(newTime / 60) - floor(currentTime / 60);

% Drop hunger stat by 5 every hour
stats.Hunger = max(0, stats.Hunger - 5 * hoursPassed);

if(stats.Hunger < 50 || stats.Fatigue>= 50 || stats.Stress >= 50)
    stats.Health= stats.Health -5;
end

if(stats.Health <=0)
    BlinkEnd(game, stats, totalDays, storyPanel, choicePanels);
end

currentTime = newTime;

