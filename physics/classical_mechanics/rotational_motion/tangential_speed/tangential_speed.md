---
tags: [rule, derived]
---

# Speed of a point on a spinning object

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v = r * omega
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | velocity along the circle | `m/s` |
| `r` | distance from the axis | `m` |
| `omega` | angular velocity | `rad/s` |

- **Conditions:** `r > 0`
- **Assumes:** rigid object turning about a fixed axis; constant distance from the axis
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Points farther from the axis move faster, even though the whole object turns at the same angular velocity. Lean proves this from the length of the arc, `s = rθ`.

## Worked example

A propeller tip is 0.15 m from the axis and spins at 628 rad/s (made-up values). Its speed is `0.15 × 628 ≈ 94 m/s`.

## When it works

Use it for a point at a fixed distance from a fixed axis. If the axis is also moving, add its velocity too.

## Common mistakes

- Using turns per second instead of rad/s.
- Using the diameter instead of the radius.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Kinematics](../../../../fields/field_kinematics.md)
- **Builds on:** [Angular velocity](../angular_velocity/angular_velocity.md), [Instantaneous velocity](../../motion/instantaneous_velocity/instantaneous_velocity.md)
- **Used to derive:** [Kepler's third law for a circular orbit](../../../astrophysics_and_cosmology/orbits/kepler_third_law/kepler_third_law.md), [Rotational kinetic energy](../rotational_kinetic_energy/rotational_kinetic_energy.md), [Bearing friction (Petrov)](../../../materials_and_solid_mechanics/wear_and_lubrication/petrov_bearing_torque/petrov_bearing_torque.md), [Circular motion in a magnetic field](../../../plasma_physics/charged_particle_motion/cyclotron_motion/cyclotron_motion.md)
- **Related:** [Angular speed from turns per second](../spin_rate/spin_rate.md), [Centripetal acceleration](../../motion/centripetal_acceleration/centripetal_acceleration.md), [Rolling without slipping](../rolling_without_slipping/rolling_without_slipping.md)
- **Situations:** [Bicycle wheel: Rolling at a steady speed](../../../../objects/bicycle_wheel/situations/bicycle_wheel_rolling.md)
- **Objects:** [Bicycle wheel](../../../../objects/bicycle_wheel/bicycle_wheel.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-3-relating-angular-and-translational-quantities>: Tangential speed as radius times angular speed
<!-- END GENERATED: links -->
