# Guide to Events

Events are split into two separate lists and locations:

- **Classroom events** happen during the in-class scene.
- **Hallway events** happen during the hallway scene between classes.

Each day runs one classroom event, followed by one hallway event. Common
events have a 75% selection chance and rare events have a 25% selection chance
when both rarities are available. An event's frequency controls when it may
appear again. Completion limits count completed events; a skipped event still
starts its cooldown.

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

## Classroom events

These take place in the classroom and affect school or daily stats.

### Nothing Happens (Common, Anytime)

- Focus on class: +3 Grade.
- Daydream: -3 Fatigue, -3 Stress.
- Wait: reroll the event, up to three times.

### The Pop Quiz (Common, Daily)

- Focus on the quiz: +5 Fatigue and either +10 Grade on success or +5 Grade on
  failure. Success chance uses the average of Grade and Intelligence ranks.
- Take a laidback approach: +5 Grade without extra Fatigue.

For example, Grade B (+25) and Intelligence C (+0) average to a +12.5 point
bonus, making the focused quiz success chance 62.5%.

### Nodding Off (Common, Anytime)

- Stay awake: +3 Grade, +5 Fatigue.
- Take a nap: -10 Fatigue, -5 Stress.

### The Group Project (Common, Daily)

- Confront the partner: success gives +5 Grade, -5 Stress, +5 Fatigue; failure
  gives +5 Grade, +10 Stress, +10 Fatigue. Success chance uses the average of
  Charisma, Popularity, and Intelligence ranks.
- Do the work yourself: +5 Grade, +5 Stress, +5 Fatigue.

The prototype maps `1` to confronting the partner and `2` to doing the work
yourself.

### The Surprise Presentation (Rare, Daily)

Success chance uses the average of Charisma, Intelligence, and Grade ranks:

- Success: +5 Grade, +3 Stress.
- Unsuccessful presentation: +3 Grade, +5 Stress.

### The Struggling Classmate (Rare, Once)

- Help them: +5 Fatigue and unlock the planned Study Group activity.
- Skip: no stat change.

The prototype records this event but does not yet include the Study Group
activity.

## Hallway events

These take place outside the classroom, between classes.

### Nothing Happens (Common, Anytime)

- Focus on class: +3 Grade.
- Daydream: -3 Fatigue, -3 Stress.

In the hallway, choose **Wait** to reroll the event, up to three times, or
**Take a breather** to reduce Fatigue and Stress by 3. After three rerolls,
the **Wait** choice is hidden.

### The Lost Item (Common, Daily)

Choose whether to return the wallet, keep it, or walk away:

- Turn it in: +3 Popularity.
- Keep it: Charisma rank modifies the 50% chance of +$15 and +3 Stress; if
  caught, gain +5 Stress.
- Walk away: no stat change.

### The Lost Assignment (Common, Daily)

- Keep and use it: +5 Grade, +5 Stress.
- Return it: +3 Popularity.

### The Jammed Locker (Common, Daily)

- Help open the locker: +3 Fatigue; on a 50/50 success, -5 Stress.
- Skip: no stat change.

### The Lucky Vending Machine (Common, Daily)

- Try to get the snack: Charisma and Popularity ranks modify the 50% chance of
  success. Success gives +5 Hunger, -5 Fatigue; getting caught gives +5 Stress.
- Skip: no stat change.

### The Dropped Stack (Common, Daily)

- Read the gossip note: +5 Grade, +3 Stress.
- Return the items: -5 Stress.

The prototype maps `1` to reading the note and `2` to returning the items.

### The Wandering Kitten (Rare, Once)

- Investigate: -5 Stress, -5 Fatigue, -5 Hunger; unlock the planned Kitten
  activity.
- Skip: no stat change.

The prototype records the event but does not yet include the follow-up activity.

### The Desperate Club Leader (Rare, Once)

- Join the club to unlock the planned Club Hangout activity.
- Skip: no stat change.

The prototype records the event but does not yet include the follow-up activity.

## Future activities

These activities are design ideas and are not currently in the game:

- **Study Group:** +5 Grade, +5 Fatigue.
- **Club Hangout:** -5 Stress, -5 Fatigue.
