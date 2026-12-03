function stats = applyEvent(name, choice, stats, place)
if strcmp(name, "Nothing Happens")
    if strcmp(place, "Classroom")
        if choice == 1
            stats.Grade = min(100, stats.Grade + 3);
        elseif choice == 2
            stats.Fatigue = max(0, stats.Fatigue - 3);
            stats.Stress = max(0, stats.Stress - 3);
        end
    elseif choice == 2
        stats.Fatigue = max(0, stats.Fatigue - 3);
        stats.Stress = max(0, stats.Stress - 3);
    end

elseif strcmp(name, "The Pop Quiz")
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 5);
        if rand < eventSuccessChance(stats, ["Grade", "Intelligence"])
            stats.Grade = min(100, stats.Grade + 10);
        else
            stats.Grade = min(100, stats.Grade + 5);
        end
    elseif choice == 2
        stats.Grade = min(100, stats.Grade + 5);
    end

elseif strcmp(name, "Nodding Off")
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 5);
        stats.Grade = min(100, stats.Grade + 3);
    else
        stats.Fatigue = max(0, stats.Fatigue - 10);
        stats.Stress = max(0, stats.Stress - 5);
    end

elseif strcmp(name, "The Group Project")
    if choice == 1
        stats.Grade = min(100, stats.Grade + 5);
        if rand < eventSuccessChance(stats, ...
                ["Charisma", "Popularity", "Intelligence"])
            stats.Stress = max(0, stats.Stress - 5);
            stats.Fatigue = min(100, stats.Fatigue + 5);
        else
            stats.Stress = min(100, stats.Stress + 10);
            stats.Fatigue = min(100, stats.Fatigue + 10);
        end
    elseif choice == 2
        stats.Grade = min(100, stats.Grade + 5);
        stats.Stress = min(100, stats.Stress + 5);
        stats.Fatigue = min(100, stats.Fatigue + 5);
    end

elseif strcmp(name, "The Surprise Presentation")
    if choice == 1
        if rand < eventSuccessChance(stats, ...
                ["Charisma", "Intelligence", "Grade"])
            stats.Grade = min(100, stats.Grade + 5);
            stats.Stress = min(100, stats.Stress + 3);
        else
            stats.Grade = min(100, stats.Grade + 3);
            stats.Stress = min(100, stats.Stress + 5);
        end
    end

elseif strcmp(name, "The Struggling Classmate")
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 5);
    end

elseif strcmp(name, "The Lost Item")
    if choice == 1
        stats.Popularity = min(100, stats.Popularity + 3);
    elseif choice == 2
        if rand < eventSuccessChance(stats, "Charisma")
            stats.Money = stats.Money + 15;
            stats.Stress = min(100, stats.Stress + 3);
        else
            stats.Stress = min(100, stats.Stress + 5);
        end
    end

elseif strcmp(name, "The Lost Assignment")
    if choice == 1
        stats.Grade = min(100, stats.Grade + 5);
        stats.Stress = min(100, stats.Stress + 5);
    elseif choice == 2
        stats.Popularity = min(100, stats.Popularity + 3);
    end

elseif strcmp(name, "The Jammed Locker")
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 3);
        if rand < 0.5
            stats.Stress = max(0, stats.Stress - 5);
        end
    end

elseif strcmp(name, "The Lucky Vending Machine")
    if choice == 1
        if rand < eventSuccessChance(stats, ["Charisma", "Popularity"])
            stats.Hunger = min(100, stats.Hunger + 5);
            stats.Fatigue = max(0, stats.Fatigue - 5);
        else
            stats.Stress = min(100, stats.Stress + 5);
        end
    end

elseif strcmp(name, "The Dropped Stack")
    if choice == 1
        stats.Grade = min(100, stats.Grade + 5);
        stats.Stress = min(100, stats.Stress + 3);
    elseif choice == 2
        stats.Stress = max(0, stats.Stress - 5);
    end

elseif strcmp(name, "The Wandering Kitten")
    if choice == 1
        stats.Stress = max(0, stats.Stress - 5);
        stats.Fatigue = max(0, stats.Fatigue - 5);
        stats.Hunger = max(0, stats.Hunger - 5);
    end

elseif strcmp(name, "The Desperate Club Leader")
    if choice == 1
        stats.Popularity = min(100, stats.Popularity + 3);
    end
end
end
