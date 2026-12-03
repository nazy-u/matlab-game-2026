function stats = applyEvent(name, actionTaken, stats, place)
if strcmp(name, "Nothing Happens")
    if strcmp(place, "Classroom")
        if actionTaken
            stats.Grade = min(100, stats.Grade + 3);
        else
            stats.Fatigue = max(0, stats.Fatigue - 3);
            stats.Stress = max(0, stats.Stress - 3);
        end
    end

elseif strcmp(name, "The Pop Quiz")
    if actionTaken
        stats.Fatigue = min(100, stats.Fatigue + 5);
        if rand < 0.5
            stats.Grade = min(100, stats.Grade + 10);
        else
            stats.Grade = min(100, stats.Grade + 5);
        end
    end

elseif strcmp(name, "Nodding Off")
    if actionTaken
        stats.Fatigue = min(100, stats.Fatigue + 5);
        stats.Grade = min(100, stats.Grade + 3);
    else
        stats.Fatigue = max(0, stats.Fatigue - 10);
        stats.Stress = max(0, stats.Stress - 5);
    end

elseif strcmp(name, "The Group Project")
    if actionTaken
        stats.Grade = min(100, stats.Grade + 5);
        if rand < 0.5
            stats.Stress = max(0, stats.Stress - 5);
            stats.Fatigue = min(100, stats.Fatigue + 5);
        else
            stats.Stress = min(100, stats.Stress + 10);
            stats.Fatigue = min(100, stats.Fatigue + 10);
        end
    else
        stats.Grade = min(100, stats.Grade + 5);
        stats.Stress = min(100, stats.Stress + 5);
        stats.Fatigue = min(100, stats.Fatigue + 5);
    end

elseif strcmp(name, "The Surprise Presentation")
    if actionTaken
        if rand < 0.5
            stats.Grade = min(100, stats.Grade + 5);
            stats.Stress = min(100, stats.Stress + 3);
        else
            stats.Grade = min(100, stats.Grade + 3);
            stats.Stress = min(100, stats.Stress + 5);
        end
    end

elseif strcmp(name, "The Struggling Classmate")
    if actionTaken
        stats.Fatigue = min(100, stats.Fatigue + 5);
    end

elseif strcmp(name, "The Lost Item")
    if actionTaken
        if rand < 0.5
            stats.Money = stats.Money + 15;
            stats.Stress = min(100, stats.Stress + 3);
        else
            stats.Stress = min(100, stats.Stress + 5);
        end
    end

elseif strcmp(name, "The Lost Assignment")
    if actionTaken
        stats.Grade = min(100, stats.Grade + 5);
        stats.Stress = min(100, stats.Stress + 5);
    end

elseif strcmp(name, "The Jammed Locker")
    if actionTaken
        stats.Fatigue = min(100, stats.Fatigue + 3);
        if rand < 0.5
            stats.Stress = max(0, stats.Stress - 5);
        end
    end

elseif strcmp(name, "The Lucky Vending Machine")
    if actionTaken
        if rand < 0.5
            stats.Hunger = min(100, stats.Hunger + 5);
            stats.Fatigue = max(0, stats.Fatigue - 5);
        else
            stats.Stress = min(100, stats.Stress + 5);
        end
    end

elseif strcmp(name, "The Dropped Stack")
    if actionTaken
        stats.Grade = min(100, stats.Grade + 5);
        stats.Stress = min(100, stats.Stress + 3);
    else
        stats.Stress = max(0, stats.Stress - 5);
    end

elseif strcmp(name, "The Wandering Kitten")
    if actionTaken
        stats.Stress = max(0, stats.Stress - 5);
        stats.Fatigue = max(0, stats.Fatigue - 5);
        stats.Hunger = max(0, stats.Hunger - 5);
    end
end
end
