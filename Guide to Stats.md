# Guide to Stats

## Daily stats

These values are kept between events and stay between 0 and 100:

| Stat | Starting value | What it represents |
|---|---:|---|
| Health | 80 | The player's overall health |
| Hunger | 100 | How hungry the player is |
| Fatigue | 20 | How tired the player is |
| Stress | 30 | How stressed the player is |

Hunger decreases by 5 for each hour the player is awake. Eating lunch alone or
successfully getting a vending-machine snack restores 35 Hunger.

## School stats

Each subject has its own grade from 0 to 100. Event odds use these grade ranks:

| Subject grade | Letter grade |
|---:|:---:|
| 81-100 | A |
| 61-80 | B |
| 41-60 | C |
| 0-40 | D/F |

The game tracks Math, English, History, and Science grades separately.
The week goal is to finish with at least a B (61 points) in every subject.

## Cumulative stats

These are cumulative skills that affect selected event outcomes:

- Intelligence
- Popularity
- Charisma

The game starts each at 50.

Press **9** during an event to switch the side panel between daily stats and
the **Subjects** and **Skills** view. The alternate view shows the four
subject grades and cumulative skills without the day/time or Health.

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
