# MATLAB School Life Game

A small MATLAB game prototype for a student showcase. It demonstrates sprites,
keyboard input, stats, and two separate random-event lists.

## Run

Open the project in MATLAB and run:

```matlab
main
```

The game starts at the BLINK! title screen. Press `1` to start or `2` to exit.
Each of five days then shows one classroom event and one hallway event. The
scene appears above the event text and up to three numbered choices. Press the
number shown beside your choice.

## File structure

- `main.m` - shows the title screen, creates the stats, and runs the day loop.
- `BlinkEnd.m` - shows the ending after the tracked five-day school week.
- `classroom.m` and `hallway.m` - return the sprite layouts for each location.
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
