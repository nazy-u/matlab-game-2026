# Guide to Stats

## Daily stats

These values are kept between events and stay between 0 and 100:

| Stat | Starting value | What it represents |
|---|---:|---|
| Health | 80 | The player's overall health |
| Hunger | 100 | How hungry the player is |
| Fatigue | 20 | How tired the player is |
| Stress | 30 | How stressed the player is |

Money is tracked separately and is not capped.

## School stat

The current prototype has one Grade value, used for all classes:

| Grade points | Letter grade |
|---:|:---:|
| 81-100 | A |
| 61-80 | B |
| 41-60 | C |
| 1-40 | D |
| 0 | F |

The letter-grade conversion is a design reference; the game currently displays
the numeric Grade value.

## Cumulative stats

These represent skills that could affect future event outcomes:

- Intelligence
- Popularity
- Charisma

The prototype starts each at 50. Event odds do not yet use these stats.

The earlier design notes also proposed letter ranks for cumulative stats, but
their ranges leave a gap between 85 and 95 and overlap at some boundaries.
Ranks are not calculated in the current prototype, so those ranges need to be
decided before adding a rank function.
