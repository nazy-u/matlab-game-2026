# Guide to Events

Events are split into two separate lists and locations:

- **Classroom events** happen during the in-class scene.
- **Hallway events** happen during the hallway scene between classes.

Each day starts in the hallway, then runs Math, English, History, and Science.
Day 1 starts at home at 6:00 AM; going to school advances the clock to 8:00 AM.
At school arrival and between classes, choose to linger for a random hallway
event or go straight to the next class. Hallway choices take 15 minutes and
class activities take 45 minutes. After the second class, the player gets a
one-hour lunch break or can skip the meal to linger in the halls or study;
later classes are shifted by the lunch hour. Hunger decreases by 5 each awake
hour. After the last class, the player has up to two hours for after-school
activities or hallway events before heading home. At home, the player can
study up to three times or sleep; sleeping advances the clock to midnight and
starts the next day. Common events have a 75% selection chance and rare events
have a 25% selection chance when both rarities are available. An event's
frequency controls when it may appear again.
Completion limits count completed events; a skipped event still starts its
cooldown.

Some outcomes use player ranks to modify a 50% success chance. Each relevant
stat adds its rank bonus, and bonuses are averaged when more than one stat
applies. See `Guide to Stats.md` for rank ranges and bonus values.
When an event has a success roll, its relevant ranks and current odds appear
beneath the event description.

Each event displays its own story and numbered choices in the panel under the
scene. Press the number beside the choice you want. Event story and choice
labels live in `createClassEvents.m` and `createSchoolEvents.m`; matching
stat effects and outcome dialogue are in `applyEvent.m`. After choosing, press
**Continue** to read the outcome; if stats changed, press it again after
reviewing the changes. Choices with no stat changes finish after one press.
Press **9** during an event or Continue screen to switch the stats panel
between daily stats and the Subjects/Skills view.

## Classroom events

These take place in the classroom and affect school or daily stats.

### Nothing Happens (Common, Anytime)

- Wait: reroll the event, up to three times.
- Take a breather: -3 Fatigue, -3 Stress.

### The Pop Quiz (Common, Anytime)

- Focus on the quiz: +5 Fatigue and either +10 to the current subject grade on
  success or -3 on failure. Success chance uses the average of that subject's
  grade and Intelligence ranks.
- Take a laidback approach: +5 to the current subject grade without extra
  Fatigue.

The quiz can appear in consecutive classes, up to three times total.

### Nodding Off (Common, Anytime)

- Stay awake: +3 to the current subject grade, +5 Fatigue.
- Take a nap: -10 Fatigue, -5 Stress.

### The Group Project (Common, Daily)

- Confront the partner: success gives +5 to the current subject grade, -5
  Stress, +5 Fatigue; failure loses 3 subject points and gives +10 Stress,
  +10 Fatigue. Success chance uses the average of
  Charisma, Popularity, and Intelligence ranks.
- Do the work yourself: +5 to the current subject grade, +5 Stress, +5 Fatigue.

The prototype maps `1` to confronting the partner and `2` to doing the work
yourself.

### The Surprise Presentation (Rare, Anytime)

Success chance uses the average of Charisma, Intelligence, and the current
subject's grade rank. It can appear in consecutive classes, up to two times
total:

- Success: +5 to the subject grade, +3 Stress.
- Unsuccessful presentation: -3 to the subject grade, +5 Stress.

### The Struggling Classmate (Rare, Once)

- Help them: +5 Fatigue and unlock the Study Group activity.
- Skip: no stat change.

## Hallway events

These take place outside the classroom, between classes.

### Nothing Happens (Common, Anytime)

- Wait: reroll the event, up to three times.
- Take a breather: -3 Fatigue, -3 Stress.

After three rerolls, the **Wait** choice is hidden.

### The Lost Item (Common, Daily)

Choose whether to return the wallet, keep it, or walk away:

- Turn it in: +3 Popularity.
- Keep it: Charisma rank affects whether anyone notices. If you go unnoticed,
  gain +3 Stress; if caught, gain +5 Stress.
- Walk away: no stat change.

### The Lost Assignment (Common, Daily)

- Keep and use it: +5 to the current subject grade, +5 Stress.
- Return it: +3 Popularity.

### The Jammed Locker (Common, Daily)

- Help open the locker: +3 Fatigue; on a 50/50 success, -5 Stress.
- Skip: no stat change.

### The Lucky Vending Machine (Common, Daily)

- Try to get the snack: Charisma and Popularity ranks modify the 50% chance of
  success. Success gives +35 Hunger, -5 Fatigue; getting caught gives +5 Stress.
- Skip: no stat change.

### The Dropped Stack (Common, Daily)

- Read the gossip note: +5 to the current subject grade, +3 Stress.
- Return the items: -5 Stress.

The prototype maps `1` to reading the note and `2` to returning the items.

## Lunch

After the second class, the player can spend an hour in the cafeteria or skip
the meal and use the lunch period to linger in the halls or study. Sitting
at any cafeteria table restores +35 Hunger. Sitting with clubmates also gives
+3 Popularity when Club Hangout is unlocked; sitting with the study group also
gives +3 Intelligence when Study Group is unlocked. Skipping lunch to study or
linger in the halls does not restore Hunger. Skipping lunch to study gives +3
to a chosen subject and +5 Fatigue. Hunger decreases by 5 for each awake hour,
including the lunch hour.

### The Wandering Kitten (Rare, Once)

- Investigate: -5 Stress, -5 Fatigue, -5 Hunger; unlock the Kitten Care
  activity.
- Skip: no stat change.

### The Desperate Club Leader (Rare, Once)

- Join the club to unlock the Club Hangout activity.
- Skip: no stat change.

## After-school activities

Completing the helpful choice in each event unlocks its activity for later
that day. Each activity takes one hour and can be done once per evening:

- **Study Group:** +3 to the lowest subject grade, +5 Fatigue.
- **Kitten Care:** +5 Charisma, +5 Fatigue, -5 Stress.
- **Club Hangout:** +5 Popularity, +5 Fatigue, -5 Stress.

At home, choose any subject to study. Each study adds +3 to that subject's
grade and +5 Fatigue, up to three times per night. Sleeping reduces Fatigue by
30 and Stress by 20.
