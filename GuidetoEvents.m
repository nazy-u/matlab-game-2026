%% Guide to Events

% Indicators:
%
% T = Unlocks an activity to do outside class
%
% Rarity of Events:
% C - Common - Regular events, can be triggered anytime
% R - Rare - Occurs less commonly, but can be triggered anytime
%
% Weighted Odds:
% P - Popularity - Popularity stat increases odds of success for this event
% Ch - Charisma - Charisma stat increases odds of success for this event
% I - Intelligence - Intelligence stat increases odds of success for this
%     event

% School (In-Class)
% These events occur within a classroom,
% but can occur in any subject.
%
% Nothing Happens(C) - Nothing special happens. 
% Focus on the class: +3 Grade
% Daydream: -3 fatigue, -3 stress
%
% The Pop Quiz(C, I) - The teacher announces a pop quiz. 
% Success, +10 grade, +5 Fatigue Fail: 5 grade, +5 Fatigue.
%
%
% Nodding Off(C) - The lesson is dragging on and the player's
% eyelids are getting heavy. They can fight to stay awake but the 
% teacher might notice(50/50).
% Success: -10 Fatigue -5 Stress Fail: -3 grade, +5 stress
% Stay Awake: +5 Fatigue, +3 grade
%
% The Group Project(C, Ch|P|I) - The player is paired with a classmate who
% isn't pulling their weight. They can do all the work themselves by 
% skipping, or confront their partner (50/50)
% Success, +5 grade, -5 stress, +5 Fatigue Fail: +10 stress, +10 fatigue, +5 grade.
% Do it yourself: +5 Stress, +5 Fatigue, +5 grade
%
% The Surprise Presentation(R, Ch|I) - The teacher calls the player to
% the front of the class to present on the spot (50/50)
% Success: +5 grade +3 stress Fail: +3 grade, +5 stress.
%
% The Struggling Classmate(R, T) - A classmate
% asks the player to help them understand the material. 
% Success: +5 Fatigue, Unlock Study Group
% Skip: N/A

% School (w/o Classes):
% -----------------
% These events occur outside of the classroom,
% and are not tied to any specific subject.
% 
%
% Nothing Happens(C) - The player waits between classes, and nothing happens. 
% 
% The Lost Item(C, Ch) - The player finds a lost watch, and can either
% turn it into the front office or keep it for themselves and risk getting
% caught (50/50).
% Success: +15$, +3 Stress Fail: +5 Stress, 
% Skip: N/A
% 
% The Lost Assignment(C) - The player finds a lost assignment for 
% one of their classes.
% Success: +5 Grade, +5 Stress
% Skip: N/A
% 
% The Jammed Locker(C) - A panicked student is trying to get into
% their locker before the bell rings, the player can attempt to open it.
% (50/50)
% Success: +3 Fatigue, -5 Stress, Fail: +3 Fatigue
% Skip: N/A
% 
% The Lucky Vending Machine(C, Ch|P) - A vending machine has a
% out-of-service sign, but there is a snack sticking out from the coils. 
% If the player kicks the machine, they get a snack, but risk being caught
% by a teacher (50/50)
% Success: +5 hunger, -5 Fatigue Fail: +5 Stress
% Skip: N/A
% 
% The Dropped Stack(C) - Player bumps into a student,
% who drops the things they were carrying. The player
% has the choice to read a secret gossip note they dropped,
% or return everything. 
% Read the Note: +5 Grade, +3 Stress
% Return: -5 Stress
% 
% The Wandering Kitten(R, T) - The player hears a faint meow from the 
% courtyard, and can choose to investigate further. Doing so will
% uncover the Kitten NPC.
% Success: -5 Stress, -5 Fatigue, Unlock Kitten
% Skip: N/A
% 
% The Desperate Club Leader(R, T) - A desperate club leader corners the
% player, and begs them to join their club to prevent it from being shut
% down. Joining unlocks the Club Hangout option after school.
% Success: Unlock Club Hangout
% Skip: N/A

% Street:
% -----------------
% 
% 
% Home:
% 
% Park:
% 
% Gym:
% 
% Study Group(S, D):
% Attending gives +5 grade, +5 fatigue.
% Club Hangout(S, D): 
% Attending the club gives -5 Stress, -5 fatigue.