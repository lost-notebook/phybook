---
tags: [rule, definition]
---

# Power from a moving force

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
P = F * v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | power supplied by the force | `W` |
| `F` | part of the force along the motion | `N` |
| `v` | velocity along the same direction | `m/s` |

- **Assumes:** force and velocity at the same moment
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Power is how quickly work is done. If a force acts along the direction of motion, its power is the force times the velocity.

## Worked example

A cyclist pushes forward with 20 N while moving at 8.0 m/s (made-up values). The power is `20 × 8.0 = 160 W`.

## When it works

It gives the power at one moment. If the force is at an angle, use only the part along the motion. Negative power means the force takes energy from the object.

## Common mistakes

- Using the whole force when it's at an angle to the motion.
- Mixing up power (in watts) and energy (in joules).

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Energy](../energy.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md), [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Used to derive:** [Driving force from engine torque](../../vehicle_dynamics/wheel_drive_force/wheel_drive_force.md), [Betz limit](../../../earth_and_environmental_physics/renewable_energy/betz_limit/betz_limit.md), [Propulsive efficiency](../../../fluid_dynamics/jet_and_rocket_propulsion/propulsive_efficiency/propulsive_efficiency.md), [Propeller efficiency](../../../fluid_dynamics/propellers/propeller_efficiency/propeller_efficiency.md)
- **Related:** [Work](../work/work.md), [Rotational power](../../rotational_motion/rotational_power/rotational_power.md), [Force needed at a steady speed](../../vehicle_dynamics/road_load/road_load.md)
- **Situations:** [Car: Driving at a steady speed](../../../../objects/car/situations/car_steady_speed.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Car](../../../../objects/car/car.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/7-4-power>: Power as the rate of doing work, and as force times velocity
<!-- END GENERATED: links -->
