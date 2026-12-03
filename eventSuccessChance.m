function chance = eventSuccessChance(stats, statNames)
bonus = 0;

for i = 1:length(statNames)
    statName = char(statNames(i));
    score = stats.(statName);

    if strcmp(statName, "Grade")
        if score >= 81
            bonus = bonus + 50;
        elseif score >= 61
            bonus = bonus + 25;
        elseif score >= 41
            bonus = bonus + 0;
        else
            bonus = bonus - 10;
        end
    elseif score >= 75
        bonus = bonus + 50;
    elseif score >= 60
        bonus = bonus + 25;
    elseif score >= 40
        bonus = bonus + 0;
    else
        bonus = bonus - 10;
    end
end

averageBonus = bonus / length(statNames);
chance = min(1, max(0, 0.5 + averageBonus / 100));
end
