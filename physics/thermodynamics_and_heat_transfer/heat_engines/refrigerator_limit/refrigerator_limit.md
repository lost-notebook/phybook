---
tags: [rule, derived]
---

# Carnot limit for a refrigerator

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
COP <= T_c / (T_h - T_c)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `COP` | coefficient of performance for cooling | none |
| `T_c` | absolute temperature of the cold space | `K` |
| `T_h` | absolute temperature of the warm side | `K` |

- **Conditions:** `T_c > 0`; `T_h > T_c`
- **Assumes:** heat moves only from one cold space to one warm side; both stay at a constant temperature; complete cycle
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the highest possible COP between two temperatures. Cooling gets harder as the temperature difference grows. Lean proves this from the second law.

## Worked example

A refrigerator works between 275 K and 295 K (made-up values). Its COP can't be more than `275 / (295 − 275) ≈ 13.8`.

## When it works

Real refrigerators have a much lower COP. For the limit on the whole refrigerator, use the temperatures of its cold space and surroundings. The fluid inside must be colder than the space it cools and warmer than its surroundings when it releases heat.

## Common mistakes

- Using Celsius for `T_c` in the top part of the fraction.
- Treating the limit as the actual COP.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Heat engines](../heat_engines.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Refrigerator performance (COP)](../refrigerator_performance/refrigerator_performance.md), [Refrigerator energy balance](../refrigerator_balance/refrigerator_balance.md), [Entropy change at constant temperature](../../entropy/entropy_change/entropy_change.md), [Second law of thermodynamics](../../laws_of_thermodynamics/second_law_thermodynamics/second_law_thermodynamics.md)
- **Related:** [Carnot limit on efficiency](../carnot_limit/carnot_limit.md)
- **Situations:** [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-5-the-carnot-cycle>: The limit for a Carnot refrigerator
<!-- END GENERATED: links -->
