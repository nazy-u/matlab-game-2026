%% Guide to Events

% Indicators:
% (0/#): How many times the event can be 'completed' in a run.
% (Completion only counts when completed fully/reward is fulfilled)
% Not having this indicator means there is no limit.
% 
% A: This event can happen multiple times a day
% D: This event can happen once every day
% W: This event can happen once every week
% 
% H: This event cannot be ignored/ran away from until completed, and
%    options are limited/altered by the event
% T: This event triggers/unlocks events/activities after completion
% 

% Rarity of Events:
% C - Common - Regular events, can be triggered anytime
% R - Rare - Occurs less commonly, but can be triggered anytime
% S - Secret - Has prerequisites that needs to be fulfilled before being
% triggered
% 

% School (In-Class)
% These events occur within a classroom,
% but can occur in any subject.
%
% Nothing Happens(A, C, H) - Nothing special happens. 
% If player chooses to focus during the class, +3 subject.
% Else, -5 fatigue.
%
% The Pop Quiz(0/3, W, C, H) - The teacher announces a pop quiz. 
% If player Intelligence >= C, or Grade >= B, +5 subject, 
% otherwise, +3 stress +3 fatigue.
%
% Nodding Off(0/3, D, C) - The lesson is dragging on and the player's
% eyelids are getting heavy. They can fight to stay awake for +3 subject, 
% +5 fatigue, or put their head down for -10 fatigue, -3 subject and +5 stress 
% if the teacher notices(50/50).
%
% The Group Project(0/3, W, C, H) - The player is paired with a classmate who
% isn't pulling their weight. They can do all the work themselves for +5 
% subject, +5 stress and +10 fatigue, or confront the partner. If 
% player Popularity >= C or Charisma >= B, +5 subject, +3 popularity,
% otherwise, +10 stress, +10 fatigue, +5 subject.
%
% The Surprise Presentation(0/2, W, R, H) - The teacher calls the player to
% the front of the class to present on the spot. 
% If player Charisma >=B, popularity>=B, or subject>=B, they impress
% everyone for +5 popularity and +5 in that subject. Otherwise they stumble
% through it for +5 stress, +3 subject.
%
% The Struggling Classmate(0/1, W, R, T, H) - A classmate
% asks the player to help them understand the material. Helping
% gives +5 popularity, +3 stress, and unlocks the
% Study Group option after school, else focus on class for +3 subject.

% School (w/o Classes):
% -----------------
% These events occur outside of the classroom,
% and are not tied to any specific subject.
% 
%
% Nothing Happens(A, C) - The player waits between classes, and nothing happens. 
% 
% The Lost Item(0/3, W, C) - The player finds a lost item, and can either
% turn it into the front office or keep it for themselves. 
% Returning gives +3 popularity, keeping gives +15$ at cost of +5 stress.
% 
% The Lost Assignment(0/3, W, C) - The player finds a lost assignment for 
% one of their subjects, they can either keep it for +3 in that subject at
% cost of +3 stress, or return it for +3 popularity.
% 
% The Jammed Locker(0/3, D, C) - A panicked student is trying to get into
% their locker before the bell rings, if the player has strength C
% or greater, they can open the locker and gain +3 popularity.
% 
% The Lucky Vending Machine(0/3, D, C) - A vending machine has a
% out-of-service sign, but there is a snack sticking out from the coils. 
% If the player kicks the machine, they get a snack, but risk being caught
%  by a teacher +10 Hunger, +3 Stress
% 
% The Dropped Stack(0/3, W, C) - Player bumps into a student,
% who drops the things they were carrying. The player
% has the choice to read a secret gossip note they dropped,
% or return everything for a +3 to popularity. Reading the note can either
% yield answers to an upcoming quiz (+5 in that subject, -3 popularity) or 
% 
% The Wandering Kitten(0/1, W, R, T) - The player hears a faint meow from the 
% courtyard, and can choose to investigate further. Doing so will
% uncover the Kitten NPC, which the player can visit between classes 
% to reduce stress & fatigue by -5 at the cost of -5 hunger.
% 
% The Desperate Club Leader(0/1, W, R, T) - A desperate club leader corners the
% player, and begs them to join their club to prevent it from being shut
% down. Joining unlocks the Club Hangout option after school.
% 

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
% Attending gives +5 subject in any subject the player chooses, +5 fatigue.
% Club Hangout(S, D): 
% Attending the club gives +5 popularity, +5 fatigue.