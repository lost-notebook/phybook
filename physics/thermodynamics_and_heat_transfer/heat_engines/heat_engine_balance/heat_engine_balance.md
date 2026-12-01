---
tags: [rule, derived]
---

# Heat engine energy balance

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
W = Q_h - Q_c
```

| Symbol | Meaning | Unit |
|---|---|---|
| `W` | work done by the engine in one cycle | `J` |
| `Q_h` | heat taken from the hot source in one cycle | `J` |
| `Q_c` | heat given to the cold side in one cycle | `J` |

- **Conditions:** `Q_h >= 0`; `Q_c >= 0`
- **Assumes:** complete cycle; same internal energy at the start and end; the engine gives heat only to the cold side
- **Doesn't apply to:** part of a cycle
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A heat engine turns some heat into work and releases the rest. After a full cycle, its internal energy is back where it started.

## Worked example

In one cycle, an engine takes in 1000 J and releases 700 J (made-up values). It does `1000 − 700 = 300 J` of work.

## When it works

Use it for **complete cycles**. `Q_h` and `Q_c` are both amounts, so neither is negative. Include any other heat losses in the balance.

## Common mistakes

- Using it for only part of a cycle.
- Giving `Q_c` a negative sign and then subtracting it.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Heat engines](../heat_engines.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md), [Combustion Physics](../../../../fields/field_combustion_physics.md)
- **Builds on:** [First law of thermodynamics](../../laws_of_thermodynamics/first_law_thermodynamics/first_law_thermodynamics.md)
- **Used to derive:** [Carnot limit on efficiency](../carnot_limit/carnot_limit.md)
- **Related:** [Heat engine efficiency](../engine_efficiency/engine_efficiency.md), [Refrigerator energy balance](../refrigerator_balance/refrigerator_balance.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-2-heat-engines>: Energy balance for a heat engine cycle
<!-- END GENERATED: links -->
