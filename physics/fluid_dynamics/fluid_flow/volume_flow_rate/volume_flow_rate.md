---
tags: [rule, definition]
---

# Volume flow rate

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Q = A * v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | volume passing each second | `m^3/s` |
| `A` | area the fluid passes through | `m^2` |
| `v` | average fluid speed straight through the area | `m/s` |

- **Conditions:** `A > 0`
- **Assumes:** v is the average speed across the area
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Volume flow rate tells you how much space the fluid passing each second takes up.

## Worked example

Water flows through a 0.0010 m² pipe at an average of 2.0 m/s (made-up values). Its flow rate is `0.0010 × 2.0 = 0.0020 m³/s`, or 2.0 litres per second.

## When it works

Use the average speed **straight through** the area. The speed is usually higher in the middle of a pipe than near its walls.

## Common mistakes

- Using the fastest speed instead of the average.
- Mixing up volume flow rate and mass flow rate.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fluid flow](../fluid_flow.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Used in results:** [Water tank and tap: ideal flow rate](../../../../objects/water_tank_and_tap/results/water_tank_and_tap_flow_rate/water_tank_and_tap_flow_rate.md)
- **Related:** [Mass flow rate](../mass_flow_rate/mass_flow_rate.md), [Darcy's law for groundwater](../../../earth_and_environmental_physics/groundwater/darcy_groundwater/darcy_groundwater.md), [Poiseuille's law](../../viscosity/poiseuille_flow/poiseuille_flow.md)
- **Situations:** [Water tank and tap: Open, with friction ignored](../../../../objects/water_tank_and_tap/situations/water_tank_and_tap_flowing.md)
- **Objects:** [Water tank and tap](../../../../objects/water_tank_and_tap/water_tank_and_tap.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-5-fluid-dynamics>: Volume flow rate from area and average speed
<!-- END GENERATED: links -->
