---
tags: [rule, experimental]
---

# Fourier's law for a flat wall

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
q = k * A * (T_1 - T_2) / L
```

| Symbol | Meaning | Unit |
|---|---|---|
| `q` | heat flow from side 1 to side 2 | `W` |
| `k` | measured thermal conductivity | `W/(m*K)` |
| `A` | area of the wall | `m^2` |
| `T_1` | temperature of side 1 | `K` |
| `T_2` | temperature of side 2 | `K` |
| `L` | thickness of the wall | `m` |

- **Conditions:** `k > 0`; `A > 0`; `L > 0`
- **Assumes:** steady heat flow straight through a flat wall; constant thermal conductivity; no heat is produced inside the wall
- **Doesn't apply to:** walls still warming up or cooling down; curved walls, such as thick pipes
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Heat flows through a wall from its hotter side to its colder side. It flows faster through a large, thin wall that conducts heat well.

## Worked example

A 10 m² wall is 0.20 m thick, with `k = 0.50 W/(m·K)`. One side is 20 K warmer than the other, so `q = 0.50 × 10 × 20 / 0.20 = 500 W` (made-up values).

## When it works

Use it after temperatures stop changing, and when little heat flows out through the edges. Use temperatures **at the wall's surfaces**, not in the air nearby. Pipes need a different formula because their area changes with radius.

## Common mistakes

- Using air temperatures instead of surface temperatures.
- Using it while the wall is still warming up.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Conduction](../conduction.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Used to derive:** [Thermal resistance of a flat wall](../wall_thermal_resistance/wall_thermal_resistance.md)
- **Related:** [Heat flow from cooling ocean floor](../../../earth_and_environmental_physics/geothermal_heat/half_space_heat_flow/half_space_heat_flow.md), [Darcy's law for groundwater](../../../earth_and_environmental_physics/groundwater/darcy_groundwater/darcy_groundwater.md), [Fick's first law](../../../materials_and_solid_mechanics/diffusion/fick_first_law/fick_first_law.md), [Biot number](../../convection/biot_number/biot_number.md)
- **Situations:** [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node117.html>: Steady heat conduction through a flat slab
- <https://openstax.org/books/university-physics-volume-2/pages/1-6-mechanisms-of-heat-transfer>: Rate of heat conduction through a slab
<!-- END GENERATED: links -->
