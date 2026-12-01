---
tags: [rule, definition]
---

# Refrigerator performance (COP)

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
COP = Q_c / W
```

| Symbol | Meaning | Unit |
|---|---|---|
| `COP` | coefficient of performance | none |
| `Q_c` | heat taken from the cold space | `J` |
| `W` | work put into the refrigerator | `J` |

- **Conditions:** `W > 0`
- **Assumes:** complete cycles
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This shows how much heat a refrigerator moves for each joule of work. It can be **greater than 1**, because the work moves heat that's already there. The energy from the work is also released to the warm side.

## Worked example

A refrigerator takes 300 J from its cold space using 100 J of work (made-up values). Its COP is `300 / 100 = 3.0`.

## When it works

Use it for cooling. A heat pump used for **heating** has a different COP: the heat delivered, `Q_h`, divided by `W`.

## Common mistakes

- Calling this an efficiency that can't be more than 1.
- Mixing up the COPs for cooling and heating.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Heat engines](../heat_engines.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Used to derive:** [Carnot limit for a refrigerator](../refrigerator_limit/refrigerator_limit.md)
- **Used in results:** [Refrigerator: heat released to the room](../../../../objects/refrigerator/results/refrigerator_heat_to_room/refrigerator_heat_to_room.md)
- **Related:** [Refrigerator energy balance](../refrigerator_balance/refrigerator_balance.md)
- **Situations:** [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-3-refrigerators-and-heat-pumps>: Coefficient of performance of a refrigerator
<!-- END GENERATED: links -->
