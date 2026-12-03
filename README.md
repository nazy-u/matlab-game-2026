# MATLAB School Life Game

A small MATLAB game prototype for a student showcase. It demonstrates sprites,
keyboard input, stats, and two separate random-event lists.

## Run

Open the project in MATLAB and run:

```matlab
main
```

The game starts at the BLINK! title screen. Press `1` to start or `2` to exit.
You begin at home at 6:00 AM and read a short tutorial before going to school
at 8:00 AM. Each of five school days runs Math, English, History, then Science,
with a hallway activity after each class. Classes take 45 minutes and hallway
activities take 15 minutes, ending each school day at noon. Press `9` to
switch the stats panel between daily stats and the Subjects/Skills view.

## File structure

- `main.m` - shows the title screen, creates the stats, and runs the five-day
  subject schedule.
- `BlinkEnd.m` - shows the ending after the tracked five-day school week.
- `homeScene.m` - returns the tiled layout for the player's home.
- `classroom.m` and `hallway.m` - return the sprite layouts for each location.
- `formatGameTime.m` - turns the current minutes into a readable clock time.
- `createClassEvents.m` and `createSchoolEvents.m` - define separate event
  lists, including editable story text and three choice labels per event.
- `runEventTurn.m` - displays a location, story, and numbered choices, handles
  the selected event option, shows its outcome and stat changes across two
  Continue prompts, and updates stats.
- For `Nothing Happens` in either location, choosing `Wait` rerolls the event
  up to three times. After that, `Wait` is hidden and the other choices remain.
- To customize an event, edit its story and `Choice1`, `Choice2`, or `Choice3`
  text in the matching event-list file. Leave a choice empty to hide it.
- Choice effects and completion tracking are selected by choice number in
  `applyEvent.m` and `runEventTurn.m`; update those when adding or reordering
  choices with different effects.
- The game window keeps the current stats visible in a side panel and briefly
  shows signed changes beside stats affected by an event.
- `simpleGameEngine.m` - draws sprites and reads keyboard input.
- `triggerRandomEvent.m` - filters eligible events and chooses one.
- `completeEvent.m` - saves the chosen event's day and completion count.
- `applyEvent.m` - changes stats when an event is completed or skipped.
- `eventSuccessChance.m` - converts relevant stat ranks into event success odds.
- `statsSummary.m` - formats stats for the game window.
- `Frequency.m` and `Rarity.m` - small enums used by events.
- `Guide to Events.md` and `Guide to Stats.md` - explain event and stat design.
