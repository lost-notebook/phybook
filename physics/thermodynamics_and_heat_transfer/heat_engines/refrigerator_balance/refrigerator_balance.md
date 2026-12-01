---
tags: [rule, derived]
---

# Refrigerator energy balance

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Q_h = Q_c + W
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q_h` | heat given to the warm side in one cycle | `J` |
| `Q_c` | heat taken from the cold space in one cycle | `J` |
| `W` | work put into the refrigerator in one cycle | `J` |

- **Conditions:** `Q_h >= 0`; `Q_c >= 0`; `W >= 0`
- **Assumes:** complete cycle; same internal energy at the start and end; no other heat transfer
- **Doesn't apply to:** part of a cycle
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A refrigerator uses work to move heat from a cold space to a warmer one. The warm side receives **both** the heat that was moved and the energy from the work.

## Worked example

In one cycle, a refrigerator takes 300 J from its cold space and uses 100 J of work (made-up values). It releases `300 + 100 = 400 J`.

## When it works

Use it for complete cycles. All three values are amounts, so none is negative. Here, `W` is the work put **into** the refrigerator.

## Common mistakes

- Leaving out the energy from the work.
- Thinking an open refrigerator can cool a closed room overall.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Heat engines](../heat_engines.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [First law of thermodynamics](../../laws_of_thermodynamics/first_law_thermodynamics/first_law_thermodynamics.md)
- **Used to derive:** [Carnot limit for a refrigerator](../refrigerator_limit/refrigerator_limit.md)
- **Used in results:** [Refrigerator: heat released to the room](../../../../objects/refrigerator/results/refrigerator_heat_to_room/refrigerator_heat_to_room.md)
- **Related:** [Heat engine energy balance](../heat_engine_balance/heat_engine_balance.md), [Refrigerator performance (COP)](../refrigerator_performance/refrigerator_performance.md)
- **Situations:** [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-3-refrigerators-and-heat-pumps>: Energy balance for refrigerators and heat pumps
<!-- END GENERATED: links -->
