---
tags: [rule, derived]
---

# Carnot limit on efficiency

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
e <= 1 - T_c / T_h
```

| Symbol | Meaning | Unit |
|---|---|---|
| `e` | engine efficiency, where 1 is 100% | none |
| `T_c` | absolute temperature of the cold side | `K` |
| `T_h` | absolute temperature of the hot source | `K` |

- **Conditions:** `T_c > 0`; `T_h > T_c`
- **Assumes:** heat moves only to or from one hot source and one cold side; both stay at a constant temperature; complete cycle
- **Doesn't apply to:** devices that aren't heat engines, such as fuel cells
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

No heat engine working between these two temperatures can be more efficient than this. **The limit comes from the second law, not from poor design.** Lean proves it by adding up the entropy changes of the hot source and cold side.

## Worked example

An engine works between 600 K and 300 K (made-up values). Its efficiency can't be more than `1 − 300 / 600 = 0.50`, or 50%.

## When it works

Use it for an engine with one steady hot source and one steady cold side. Real engines don't reach this limit. Devices such as fuel cells aren't heat engines, so this limit doesn't apply to them.

## Common mistakes

- Using Celsius instead of kelvin.
- Treating the limit as the engine's actual efficiency.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Heat engines](../heat_engines.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Heat engine efficiency](../engine_efficiency/engine_efficiency.md), [Heat engine energy balance](../heat_engine_balance/heat_engine_balance.md), [Entropy change at constant temperature](../../entropy/entropy_change/entropy_change.md), [Second law of thermodynamics](../../laws_of_thermodynamics/second_law_thermodynamics/second_law_thermodynamics.md)
- **Related:** [Carnot limit for a refrigerator](../refrigerator_limit/refrigerator_limit.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-5-the-carnot-cycle>: The Carnot engine and the limit on efficiency
<!-- END GENERATED: links -->
