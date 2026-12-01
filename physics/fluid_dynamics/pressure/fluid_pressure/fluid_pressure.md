---
tags: [rule, definition]
---

# Pressure

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
p = F / A
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p` | pressure | `Pa` |
| `F` | force at right angles to the surface | `N` |
| `A` | area of the surface | `m^2` |

- **Conditions:** `A > 0`
- **Assumes:** the force is spread evenly over the area
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Pressure is how much force pushes on each square metre. The same force on a smaller area gives a higher pressure. In a still fluid, pressure pushes equally in all directions.

## Worked example

A force of 100 N pushes evenly on 0.010 m² (made-up values). The pressure is `100 / 0.010 = 10 000 Pa`.

## When it works

Use the part of the force at right angles to the surface. If pressure varies, this gives the average.

## Common mistakes

- Using a force that's parallel to the surface.
- Mixing up absolute pressure and gauge pressure. Gauge pressure is measured relative to the surrounding air.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Pressure](../pressure.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Used to derive:** [Tension in a blood vessel wall (Laplace)](../../../biophysics/blood_flow/vessel_wall_tension/vessel_wall_tension.md), [Archimedes' principle](../../buoyancy/buoyant_force/buoyant_force.md), [Hydraulic press](../hydraulic_press/hydraulic_press.md), [Pressure with depth](../hydrostatic_pressure/hydrostatic_pressure.md), [Gas pressure from moving molecules](../../../statistical_mechanics/kinetic_theory/kinetic_gas_pressure/kinetic_gas_pressure.md), [Work by a gas at constant pressure](../../../thermodynamics_and_heat_transfer/gases/constant_pressure_work/constant_pressure_work.md)
- **Related:** [Highest pressure in a round Hertz contact](../../../materials_and_solid_mechanics/contact/hertz_peak_pressure/hertz_peak_pressure.md), [Normal stress](../../../materials_and_solid_mechanics/stress/normal_stress/normal_stress.md)
- **Situations:** [Bursting balloon: Bursting](../../../../objects/bursting_balloon/situations/bursting_balloon_bursting.md)
- **Objects:** [Bursting balloon](../../../../objects/bursting_balloon/bursting_balloon.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-1-fluids-density-and-pressure>: Pressure as force divided by area
<!-- END GENERATED: links -->
