# MATLAB School Life Game

A small MATLAB game prototype for a student showcase. It demonstrates sprites,
keyboard input, stats, and random events in only a few easy-to-read files.

## Run

Open the project in MATLAB and run:

```matlab
main
```

The game runs for five days. Press `1` to complete the displayed event or `2`
to skip it.

## File structure

- `main.m` - starts the game and runs the day loop.
- `simpleGameEngine.m` - draws sprites and reads keyboard input.
- `createEvents.m` - stores the events and their limits.
- `triggerRandomEvent.m` - filters eligible events and chooses one.
- `completeEvent.m` - saves the chosen event's day and completion count.
- `applyEvent.m` - changes stats when an event is completed or skipped.
- `statsSummary.m` - formats stats for the game window.
- `Frequency.m` and `Rarity.m` - small enums used by events.
