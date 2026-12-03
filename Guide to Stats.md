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

The current prototype has one Grade value, used for all classes. Event odds
use these grade ranks:

| Grade points | Letter grade |
|---:|:---:|
| 81-100 | A |
| 61-80 | B |
| 41-60 | C |
| 0-40 | D/F |

The letter-grade conversion is a design reference; the game currently displays
the numeric Grade value.

## Cumulative stats

These represent skills that could affect future event outcomes:

- Intelligence
- Popularity
- Charisma

The prototype starts each at 50. These stats now affect success odds for
selected events.

For Intelligence, Popularity, and Charisma, event odds use these ranks:

| Score | Rank |
|---:|:---:|
| 75-100 | A/S |
| 60-74 | B |
| 40-59 | C |
| 0-39 | D |

When an event uses a stat, its rank adds to a 50% base success chance: A/S adds
50 percentage points, B adds 25, C adds 0, and D subtracts 10. For events using
multiple stats, the rank bonuses are averaged before they are added to 50%.
Final chances are kept between 0% and 100%.
