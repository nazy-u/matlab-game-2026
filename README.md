# MATLAB School Life Game

A small MATLAB game prototype for a student showcase. It demonstrates sprites,
keyboard input, stats, and two separate random-event lists.

## Run

Open the project in MATLAB and run:

```matlab
main
```

The game starts at the BLINK! title screen. Press `1` to start or `2` to exit.
Each of five days then shows one classroom event and one hallway event. Press
`1` to do an event or `2` to skip it.

## File structure

- `main.m` - shows the title screen, creates the stats, and runs the day loop.
- `classroom.m` and `hallway.m` - return the sprite layouts for each location.
- `createClassEvents.m` and `createSchoolEvents.m` - define separate event lists.
- `runEventTurn.m` - displays a location, handles one event, and updates stats.
- The game window keeps the current stats visible in a side panel and briefly
  shows signed changes beside stats affected by an event.
- `simpleGameEngine.m` - draws sprites and reads keyboard input.
- `triggerRandomEvent.m` - filters eligible events and chooses one.
- `completeEvent.m` - saves the chosen event's day and completion count.
- `applyEvent.m` - changes stats when an event is completed or skipped.
- `statsSummary.m` - formats stats for the game window.
- `Frequency.m` and `Rarity.m` - small enums used by events.
- `Guide to Events.md` and `Guide to Stats.md` - explain event and stat design.
