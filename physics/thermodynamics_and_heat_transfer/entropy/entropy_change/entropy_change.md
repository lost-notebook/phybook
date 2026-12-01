---
tags: [rule, definition]
---

# Entropy change at constant temperature

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
dS = Q / T
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dS` | entropy change of the system | `J/K` |
| `Q` | heat added to the system reversibly | `J` |
| `T` | constant absolute temperature | `K` |

- **Conditions:** `T > 0`
- **Assumes:** constant temperature; reversible heat transfer, or a large heat source that stays at one temperature
- **Doesn't apply to:** changing temperature without an integral
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the entropy change when heat is added at constant temperature. The same heat changes entropy more at a lower temperature. When heat leaves, `Q` is negative.

## Worked example

A large water bath stays at 300 K as it takes in 600 J (made-up values). Its entropy rises by `600 / 300 = 2.0 J/K`.

## When it works

Use it for a large heat source or a reversible change at constant temperature. If temperature changes, use an integral along a reversible path between the same two states.

## Common mistakes

- Using Celsius instead of kelvin.
- Using the actual heat from an irreversible change for an object whose temperature changes.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Entropy](../entropy.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Used to derive:** [Carnot limit on efficiency](../../heat_engines/carnot_limit/carnot_limit.md), [Carnot limit for a refrigerator](../../heat_engines/refrigerator_limit/refrigerator_limit.md)
- **Related:** [Celsius to kelvin](../../temperature/celsius_to_kelvin/celsius_to_kelvin.md), [Boltzmann's entropy formula](../../../statistical_mechanics/microstates/boltzmann_entropy/boltzmann_entropy.md), [Pressure and temperature at a phase change](../../../statistical_mechanics/phase_transitions/phase_boundary_slope/phase_boundary_slope.md), [Second law of thermodynamics](../../laws_of_thermodynamics/second_law_thermodynamics/second_law_thermodynamics.md)
- **Situations:** [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-6-entropy>: Entropy change for reversible heat transfer
<!-- END GENERATED: links -->
