---
tags: [rule, derived]
---

# Thermal resistances in series

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
R_total = R_1 + R_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R_total` | total thermal resistance | `K/W` |
| `R_1` | thermal resistance of layer 1 | `K/W` |
| `R_2` | thermal resistance of layer 2 | `K/W` |

- **Conditions:** `R_1 > 0`; `R_2 > 0`
- **Assumes:** steady heat flow; all the heat passes through both layers; any resistance between the layers is included
- **Doesn't apply to:** side-by-side heat paths
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When the same heat must pass through several layers, their resistances add up. This includes the thin layer of air next to a surface.

## Worked example

A wall has layers with resistances of 0.040 and 0.16 K/W (made-up values). Their total is `0.040 + 0.16 = 0.20 K/W`.

## When it works

Use it for layers one after another. For more than two layers, keep adding. Gaps or poor contact between layers add resistance too.

## Common mistakes

- Adding resistances for paths that are **side by side**, such as a wall and a window.
- Leaving out the air next to the surfaces.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Conduction](../conduction.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Thermal resistance](../thermal_resistance/thermal_resistance.md)
- **Related:** [Resistors in series](../../../electromagnetism/circuits/series_resistors/series_resistors.md), [Heat exchanger](../../convection/heat_exchanger_rate/heat_exchanger_rate.md)
- **Situations:** [Cup of tea: Cooling in a covered cup](../../../../objects/cup_of_tea/situations/cup_of_tea_cooling.md), [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Cup of tea](../../../../objects/cup_of_tea/cup_of_tea.md), [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node118.html>: Adding thermal resistances in series
<!-- END GENERATED: links -->
