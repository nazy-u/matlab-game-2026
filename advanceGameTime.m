% Increment the time
function [stats, currentTime] = advanceGameTime(stats, currentTime, minutes)
newTime = currentTime + minutes;

% increment hours every 60 minutes
hoursPassed = floor(newTime / 60) - floor(currentTime / 60);

% Drop hunger stat by 5 every hour
stats.Hunger = max(0, stats.Hunger - 5 * hoursPassed);

% Low hunger and high stress or fatigue cause separate health loss.
if hoursPassed > 0
    healthLossPerHour = 0;
    if stats.Hunger < 50
        healthLossPerHour = healthLossPerHour + 5;
    end
    if stats.Stress > 30 || stats.Fatigue > 30
        healthLossPerHour = healthLossPerHour + 2;
    end
    stats.Health = max(0, stats.Health - healthLossPerHour * hoursPassed);
end

currentTime = newTime;

