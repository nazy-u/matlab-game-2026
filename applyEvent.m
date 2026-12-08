% Event handler, handles all the stats and dialogue options
function [stats, outcome] = applyEvent(name, choice, stats, place, subject)

outcome = "";

if name == "Nothing Happens"
    if place == "Classroom"
        if choice == 1
            % Increase players grade in that subject by 4,
            % with upper limit 100

            stats.(subject) = min(100, stats.(subject) + 4);
            outcome = "You focus intently on the lesson, and learn something new.";

        elseif choice == 2

            stats.Fatigue = max(0, stats.Fatigue - 5);
            stats.Stress = max(0, stats.Stress - 5);
            outcome = "You lay your head down and dream about being home.";

        end
    elseif choice == 2
        stats.Fatigue = max(0, stats.Fatigue - 5);
        stats.Stress = max(0, stats.Stress - 5);
        outcome = "You slouch back on a locker and try to relax before class starts.";
    end

elseif name == "The Pop Quiz"
    if choice == 1
        % Random decimal 0-1 < 
        if rand < eventSuccessChance(stats, [subject, "Intelligence"])
            stats.(subject) = min(100, stats.(subject) + 8);
            stats.Fatigue = min(100, stats.Fatigue + 8);
            stats.Stress = min(100, stats.Stress + 4);
            outcome = "You stay focused through the last question and finish strong.";

        else
            stats.(subject) = max(0, stats.(subject) - 5);
            stats.Fatigue = min(100, stats.Fatigue + 12);
            stats.Stress = min(100, stats.Stress + 18);
            outcome = "You miss several questions and lose 5 points in the subject.";
   
        end
    elseif choice == 2
        stats.(subject) = min(100, stats.(subject) + 3);
        stats.Fatigue = max(0, stats.Fatigue - 4);
        stats.Stress = max(0, stats.Stress - 5);
        outcome = "You relax, take the quiz at your own pace, and avoid extra pressure.";
    end

elseif name == "Nodding Off"
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 10);
        stats.Stress = min(100, stats.Stress + 3);
        stats.(subject) = min(100, stats.(subject) + 4);
        outcome = "You fight to keep your eyes open and catch a little more of the lesson.";
    else
        stats.Fatigue = max(0, stats.Fatigue - 12);
        stats.Stress = max(0, stats.Stress - 8);
        outcome = "You rest your head for a moment and wake feeling refreshed.";
    end

elseif name == "The Group Project"
    if choice == 1
        if rand < eventSuccessChance(stats, ...
                ["Charisma", "Popularity", "Intelligence"])
            stats.(subject) = min(100, stats.(subject) + 5);
            stats.Stress = max(0, stats.Stress - 6);
            stats.Fatigue = min(100, stats.Fatigue + 6);
            stats.Popularity = min(100, stats.Popularity + 3);
            outcome = "Your partner listens, and you agree on a plan for the project.";
        else
            stats.(subject) = max(0, stats.(subject) - 5);
            stats.Stress = min(100, stats.Stress + 20);
            stats.Fatigue = min(100, stats.Fatigue + 16);
            outcome = "The conversation turns tense, and you lose 5 points in the subject.";
        end
    elseif choice == 2
        stats.(subject) = min(100, stats.(subject) + 6);
        stats.Stress = min(100, stats.Stress + 14);
        stats.Fatigue = min(100, stats.Fatigue + 12);
        outcome = "You take over the project and get the work done yourself.";
    elseif choice == 3
        stats.Stress = min(100, stats.Stress + 2);
        outcome = "You step away from the argument and leave the project for now.";
    end

elseif name == "The Surprise Presentation"
    if choice == 1
        if rand < eventSuccessChance(stats, ...
                ["Charisma", "Intelligence", subject])
            stats.(subject) = min(100, stats.(subject) + 6);
            stats.Intelligence = min(100, stats.Intelligence + 3);
            stats.Stress = min(100, stats.Stress + 5);
            stats.Fatigue = min(100, stats.Fatigue + 4);
            outcome = "You find your rhythm and deliver a clear presentation.";
        else
            stats.(subject) = max(0, stats.(subject) - 5);
            stats.Stress = min(100, stats.Stress + 20);
            stats.Fatigue = min(100, stats.Fatigue + 12);
            outcome = "You lose your place and 5 points in the subject.";
        end
    elseif choice == 2
        stats.Stress = min(100, stats.Stress + 2);
        outcome = "You decide not to present and quietly return to your seat.";
    end

elseif name == "The Struggling Classmate"
    if choice == 1
        stats.(subject) = min(100, stats.(subject) + 4);
        stats.Popularity = min(100, stats.Popularity + 4);
        stats.Fatigue = min(100, stats.Fatigue + 7);
        stats.Stress = min(100, stats.Stress + 2);
        outcome = "You walk your classmate through the lesson until it clicks.";
    elseif choice == 2
        outcome = "You apologize and head to class, leaving them to find another time to study.";
    end

elseif name == "The Lost Item"
    if choice == 1
        stats.Popularity = min(100, stats.Popularity + 5);
        stats.Stress = max(0, stats.Stress - 2);
        outcome = "You bring the wallet to the office, where its owner can find it.";
    elseif choice == 2
        if rand < eventSuccessChance(stats, "Charisma")
            stats.Stress = min(100, stats.Stress + 12);
            stats.Fatigue = min(100, stats.Fatigue + 4);
            outcome = "You slip away unnoticed, but feel uneasy about keeping the wallet.";
        else
            stats.Popularity = max(0, stats.Popularity - 8);
            stats.Stress = min(100, stats.Stress + 24);
            stats.Fatigue = min(100, stats.Fatigue + 10);
            outcome = "A nearby student spots you and calls you out.";
        end
    elseif choice == 3
        outcome = "You leave the wallet where it is and keep walking.";
    end

elseif name == "The Lost Assignment"
    if choice == 1
        stats.(subject) = min(100, stats.(subject) + 5);
        stats.Stress = min(100, stats.Stress + 14);
        stats.Fatigue = min(100, stats.Fatigue + 5);
        outcome = "You use the assignment to review, but worry about keeping it.";
    elseif choice == 2
        stats.Popularity = min(100, stats.Popularity + 4);
        stats.Stress = max(0, stats.Stress - 3);
        outcome = "You return the assignment before its owner gets too far.";
    end

elseif name == "The Jammed Locker"
    if choice == 1
        stats.Fatigue = min(100, stats.Fatigue + 5);
        if rand < eventSuccessChance(stats, ["Charisma", "Popularity"])
            stats.Popularity = min(100, stats.Popularity + 4);
            stats.Stress = max(0, stats.Stress - 5);
            outcome = "Together, you work the locker open and your classmate thanks you.";
        else
            stats.Stress = min(100, stats.Stress + 14);
            stats.Fatigue = min(100, stats.Fatigue + 5);
            outcome = "The locker stays stuck despite your effort, and the bell is near.";
        end
    elseif choice == 2
        outcome = "You leave the student to handle the jammed locker.";
    end

elseif name == "The Lucky Vending Machine"
    if choice == 1
        if rand < eventSuccessChance(stats, ["Charisma", "Popularity"])
            stats.Hunger = min(100, stats.Hunger + 25);
            stats.Fatigue = max(0, stats.Fatigue - 5);
            outcome = "The snack drops into the tray before the teacher looks over.";
        else
            stats.Stress = min(100, stats.Stress + 18);
            stats.Fatigue = min(100, stats.Fatigue + 7);
            stats.Popularity = max(0, stats.Popularity - 3);
            outcome = "The machine rattles loudly, and the teacher catches you trying.";
        end
    elseif choice == 2
        outcome = "You leave the snack in the machine and head to class.";
    end

elseif name == "The Dropped Stack"
    if choice == 1
        stats.(subject) = min(100, stats.(subject) + 4);
        stats.Stress = min(100, stats.Stress + 14);
        stats.Fatigue = min(100, stats.Fatigue + 5);
        outcome = "You glance at the note and learn a bit of useful class gossip.";
    elseif choice == 2
        stats.Popularity = min(100, stats.Popularity + 4);
        stats.Stress = max(0, stats.Stress - 5);
        outcome = "You hand the books back without reading the note.";
    end

elseif name == "The Wandering Kitten"
    if choice == 1
        stats.Stress = max(0, stats.Stress - 10);
        stats.Fatigue = max(0, stats.Fatigue - 10);
        stats.Charisma = min(100, stats.Charisma + 5);
        stats.Popularity = min(100, stats.Popularity + 3);
        outcome = "You find a lost kitten and help it settle somewhere safe.";
    elseif choice == 2
        outcome = "You leave the kitten's hiding place undisturbed and head back.";
    end

elseif name == "The Desperate Club Leader"
    if choice == 1
        stats.Popularity = min(100, stats.Popularity + 5);
        stats.Charisma = min(100, stats.Charisma + 3);
        stats.Stress = min(100, stats.Stress + 5);
        stats.Fatigue = min(100, stats.Fatigue + 5);
        outcome = "You agree to join, and the club leader welcomes you aboard.";
    elseif choice == 2
        outcome = "You politely decline and wish the club leader luck.";
    end
end

if outcome == ""
    error('No outcome text is defined for event "%s", choice %d.', name, choice);
end
end
