% Event handler, handles all the stats and dialogue options
function [stats, outcome] = applyEvent(name, choice, stats, place, subject)

outcome = "";
subject = char(subject);

if strcmp(name, "Nothing Happens")
    if strcmp(place, "Classroom")
        if choice == 1
            stats.(subject) = min(100, stats.(subject) + 3);
            outcome = "You follow the lesson and catch an important detail.";
        elseif choice == 2
            stats.Fatigue = max(0, stats.Fatigue - 3);
            stats.Stress = max(0, stats.Stress - 3);
            outcome = "You let your thoughts drift and feel a little calmer.";
        end
    elseif choice == 2
        stats.Fatigue = max(0, stats.Fatigue - 3);
        stats.Stress = max(0, stats.Stress - 3);
        outcome = "You take a quiet breather before the bell.";
    end

elseif strcmp(name, "The Pop Quiz")
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 5);
        if rand < eventSuccessChance(stats, [string(subject), "Intelligence"])
            stats.(subject) = min(100, stats.(subject) + 10);
            outcome = "You stay focused through the last question and finish strong.";
        else
            stats.(subject) = min(100, stats.(subject) + 5);
            outcome = "A tricky question slows you down, but you still earn some credit.";
        end
    elseif choice == 2
        stats.(subject) = min(100, stats.(subject) + 5);
        outcome = "You take the quiz at an easy pace and pick up a few points.";
    end

elseif strcmp(name, "Nodding Off")
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 5);
        stats.(subject) = min(100, stats.(subject) + 3);
        outcome = "You fight to keep your eyes open and catch a little more of the lesson.";
    else
        stats.Fatigue = max(0, stats.Fatigue - 10);
        stats.Stress = max(0, stats.Stress - 5);
        outcome = "You rest your head for a moment and wake feeling refreshed.";
    end

elseif strcmp(name, "The Group Project")
    if choice == 1
        stats.(subject) = min(100, stats.(subject) + 5);
        if rand < eventSuccessChance(stats, ...
                ["Charisma", "Popularity", "Intelligence"])
            stats.Stress = max(0, stats.Stress - 5);
            stats.Fatigue = min(100, stats.Fatigue + 5);
            outcome = "Your partner listens, and you agree on a plan for the project.";
        else
            stats.Stress = min(100, stats.Stress + 10);
            stats.Fatigue = min(100, stats.Fatigue + 10);
            outcome = "The conversation turns tense, so you end up doing extra work.";
        end
    elseif choice == 2
        stats.(subject) = min(100, stats.(subject) + 5);
        stats.Stress = min(100, stats.Stress + 5);
        stats.Fatigue = min(100, stats.Fatigue + 5);
        outcome = "You take over the project and get the work done yourself.";
    elseif choice == 3
        outcome = "You step away from the argument and leave the project for now.";
    end

elseif strcmp(name, "The Surprise Presentation")
    if choice == 1
        if rand < eventSuccessChance(stats, ...
                ["Charisma", "Intelligence", string(subject)])
            stats.(subject) = min(100, stats.(subject) + 5);
            stats.Stress = min(100, stats.Stress + 3);
            outcome = "You find your rhythm and deliver a clear presentation.";
        else
            stats.(subject) = min(100, stats.(subject) + 3);
            stats.Stress = min(100, stats.Stress + 5);
            outcome = "You lose your place once or twice, but make it to the end.";
        end
    elseif choice == 2
        outcome = "You decide not to present and quietly return to your seat.";
    end

elseif strcmp(name, "The Struggling Classmate")
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 5);
        outcome = "You walk your classmate through the lesson until it clicks.";
    elseif choice == 2
        outcome = "You apologize and head to class, leaving them to find another time to study.";
    end

elseif strcmp(name, "The Lost Item")
    if choice == 1
        stats.Popularity = min(100, stats.Popularity + 3);
        outcome = "You bring the wallet to the office, where its owner can find it.";
    elseif choice == 2
        if rand < eventSuccessChance(stats, "Charisma")
            stats.Stress = min(100, stats.Stress + 3);
            outcome = "You slip away unnoticed, but feel uneasy about keeping the wallet.";
        else
            stats.Stress = min(100, stats.Stress + 5);
            outcome = "A nearby student spots you and calls you out.";
        end
    elseif choice == 3
        outcome = "You leave the wallet where it is and keep walking.";
    end

elseif strcmp(name, "The Lost Assignment")
    if choice == 1
        stats.(subject) = min(100, stats.(subject) + 5);
        stats.Stress = min(100, stats.Stress + 5);
        outcome = "You use the assignment to review, though you worry about keeping it.";
    elseif choice == 2
        stats.Popularity = min(100, stats.Popularity + 3);
        outcome = "You return the assignment before its owner gets too far.";
    end

elseif strcmp(name, "The Jammed Locker")
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 3);
        if rand < 0.5
            stats.Stress = max(0, stats.Stress - 5);
            outcome = "Together, you work the locker open and your classmate thanks you.";
        else
            outcome = "The locker stays stuck despite your effort, and the bell is near.";
        end
    elseif choice == 2
        outcome = "You leave the student to handle the jammed locker.";
    end

elseif strcmp(name, "The Lucky Vending Machine")
    if choice == 1
        if rand < eventSuccessChance(stats, ["Charisma", "Popularity"])
            stats.Hunger = min(100, stats.Hunger + 5);
            stats.Fatigue = max(0, stats.Fatigue - 5);
            outcome = "The snack drops into the tray before the teacher looks over.";
        else
            stats.Stress = min(100, stats.Stress + 5);
            outcome = "The machine rattles loudly, and the teacher catches you trying.";
        end
    elseif choice == 2
        outcome = "You leave the snack in the machine and head to class.";
    end

elseif strcmp(name, "The Dropped Stack")
    if choice == 1
        stats.(subject) = min(100, stats.(subject) + 5);
        stats.Stress = min(100, stats.Stress + 3);
        outcome = "You glance at the note and learn a bit of useful class gossip.";
    elseif choice == 2
        stats.Stress = max(0, stats.Stress - 5);
        outcome = "You hand the books back without reading the note.";
    end

elseif strcmp(name, "The Wandering Kitten")
    if choice == 1
        stats.Stress = max(0, stats.Stress - 5);
        stats.Fatigue = max(0, stats.Fatigue - 5);
        stats.Hunger = max(0, stats.Hunger - 5);
        outcome = "You find a lost kitten and help it settle somewhere safe.";
    elseif choice == 2
        outcome = "You leave the kitten's hiding place undisturbed and head back.";
    end

elseif strcmp(name, "The Desperate Club Leader")
    if choice == 1
        stats.Popularity = min(100, stats.Popularity + 3);
        outcome = "You agree to join, and the club leader welcomes you aboard.";
    elseif choice == 2
        outcome = "You politely decline and wish the club leader luck.";
    end
end

if outcome == ""
    error('No outcome text is defined for event "%s", choice %d.', name, choice);
end
end
