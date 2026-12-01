---
tags: [rule, definition]
---

# Rotational power

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
P = tau * omega
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | power supplied by the torque | `W` |
| `tau` | torque about the axis | `N*m` |
| `omega` | angular velocity | `rad/s` |

- **Assumes:** fixed axis; torque and angular velocity at the same moment
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is how quickly a torque transfers energy to something that's spinning. It's the rotational version of force times velocity.

## Worked example

A motor supplies 0.23 N·m of shaft torque at 628 rad/s (made-up values). The power at the shaft is `0.23 × 628 ≈ 144 W`.

## When it works

Use it for rotation about a fixed axis. If the torque acts opposite to the spin, the power is negative. A motor needs more electrical power than this because it has losses.

## Common mistakes

- Using RPM or turns per second instead of rad/s.
- Treating shaft power as battery power.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md), [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md), [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Used to derive:** [Driving force from engine torque](../../vehicle_dynamics/wheel_drive_force/wheel_drive_force.md), [Motor back-EMF](../../../electromagnetism/electric_motors/motor_back_emf/motor_back_emf.md), [Propeller efficiency](../../../fluid_dynamics/propellers/propeller_efficiency/propeller_efficiency.md)
- **Related:** [Power from a moving force](../../energy/mechanical_power/mechanical_power.md), [Angular speed from turns per second](../spin_rate/spin_rate.md), [Propeller torque](../../../fluid_dynamics/propellers/propeller_torque/propeller_torque.md)
- **Situations:** [Brake pad and disc: Braking](../../../../objects/disc_brake/situations/disc_brake_braking.md), [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Brake pad and disc](../../../../objects/disc_brake/disc_brake.md), [Motor](../../../../objects/motor/motor.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-8-work-and-power-for-rotational-motion>: Power as torque times angular velocity
<!-- END GENERATED: links -->
