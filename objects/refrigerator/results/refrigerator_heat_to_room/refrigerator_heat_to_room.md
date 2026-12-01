---
tags: [result, derived]
---

# Refrigerator: heat released to the room

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Q_h = Q_c * (1 + 1 / COP)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q_h` | heat released to the room in one cycle | `J` |
| `Q_c` | heat taken from the cold space in one cycle | `J` |
| `COP` | coefficient of performance for cooling | none |

- **Conditions:** `Q_c > 0`; `COP > 0`
- **Assumes:** complete cycles; all the work is included in the COP; no other heat transfer with the refrigerant
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the heat released to the room for the heat taken from the cold space. It's **always more** than the heat taken out. A refrigerator with a higher COP uses less work, so it releases less heat.

## Worked example

A refrigerator with a COP of 3.0 takes 300 J from its cold space (made-up values). It releases `300 × (1 + 1 / 3.0) = 400 J` to the room.

## When it works

Use a COP for the same temperatures and conditions. If it's based only on compressor work, lights, fans and other parts add more heat.

## Common mistakes

- Saying the room receives only `Q_c`.
- Using a heat pump's COP for heating.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Refrigerator](../../refrigerator.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Refrigerator energy balance](../../../../physics/thermodynamics_and_heat_transfer/heat_engines/refrigerator_balance/refrigerator_balance.md), [Refrigerator performance (COP)](../../../../physics/thermodynamics_and_heat_transfer/heat_engines/refrigerator_performance/refrigerator_performance.md)
- **Situations:** [Refrigerator: Running steadily](../../situations/refrigerator_running.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-3-refrigerators-and-heat-pumps>: Energy balance and coefficient of performance
<!-- END GENERATED: links -->
