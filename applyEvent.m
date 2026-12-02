% Applies a simple completed or skipped event outcome.
function stats = applyEvent(name, completed, stats)
if strcmp(name, "Nothing Happens")
    if completed
        stats.Grade = clamp(stats.Grade + 3);
        stats.Fatigue = clamp(stats.Fatigue + 2);
    else
        stats.Fatigue = clamp(stats.Fatigue - 3);
        stats.Stress = clamp(stats.Stress - 3);
    end

elseif strcmp(name, "The Lost Item")
    if completed
        stats.Popularity = clamp(stats.Popularity + 3);
        stats.Stress = clamp(stats.Stress + 2);
    else
        stats.Health = clamp(stats.Health - 2);
    end

elseif strcmp(name, "The Lucky Vending Machine")
    if completed
        stats.Hunger = clamp(stats.Hunger + 10);
        stats.Stress = clamp(stats.Stress - 2);
    else
        stats.Fatigue = clamp(stats.Fatigue + 3);
    end

elseif strcmp(name, "The Jammed Locker")
    if completed
        stats.Popularity = clamp(stats.Popularity + 3);
        stats.Stress = clamp(stats.Stress - 3);
    else
        stats.Fatigue = clamp(stats.Fatigue + 3);
    end

elseif strcmp(name, "The Wandering Kitten")
    if completed
        stats.Stress = clamp(stats.Stress - 5);
        stats.Fatigue = clamp(stats.Fatigue - 5);
        stats.Hunger = clamp(stats.Hunger - 5);
    end
end
end

function value = clamp(value)
value = min(100, max(0, value));
end
