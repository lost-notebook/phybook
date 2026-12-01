---
tags: [rule, experimental]
---

# Lift

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
L = C_L * rho * S * v**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `L` | size of the lift | `N` |
| `C_L` | measured lift coefficient | none |
| `rho` | air density | `kg/m^3` |
| `S` | reference area used to measure C_L | `m^2` |
| `v` | speed relative to the air | `m/s` |

- **Conditions:** `rho > 0`; `S > 0`
- **Assumes:** C_L was measured for this shape and angle in matching conditions
- **Doesn't apply to:** conditions where C_L wasn't measured
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Lift acts at **right angles to the airflow** coming towards an object. It isn't always straight up. The lift coefficient includes the effects of the object's shape and its angle to the airflow.

## Worked example

A small wing has an area of 0.030 m² and moves at 4.0 m/s through air with a density of 1.2 kg/m³, with `C_L = 0.50` (made-up values). Its lift is `0.50 × 1.2 × 0.030 × 4.0² / 2 ≈ 0.14 N`.

## When it works

Use a `C_L` measured for the same shape, angle and similar conditions, and the same reference area. When a wing stalls, lift can drop as its angle increases.

## Common mistakes

- Assuming lift always points straight up.
- Using a constant `C_L` as the wing's angle changes.
- Adding the pressure forces on the wing as well. Lift already includes them.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lift](../lift.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Used to derive:** [Stall speed in level flight](../stall_speed/stall_speed.md)
- **Describes the same effect as:** [Ideal lift of a spinning ball](../../../classical_mechanics/ballistics/spinning_ball_lift/spinning_ball_lift.md)
- **Related:** [Dynamic pressure](../dynamic_pressure/dynamic_pressure.md), [Air drag](../../drag/air_drag/air_drag.md), [Induced drag coefficient](../../drag/induced_drag/induced_drag.md), [Lift-to-drag ratio](../lift_to_drag_ratio/lift_to_drag_ratio.md)
- **Situations:** [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md), [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Football](../../../../objects/football/football.md), [Paper plane](../../../../objects/paper_plane/paper_plane.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/lift-equation/>: Lift from a measured lift coefficient, density, area and speed
<!-- END GENERATED: links -->
