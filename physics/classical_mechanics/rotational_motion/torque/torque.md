---
tags: [rule, definition]
---

# Torque

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
tau = r * F * sin(theta)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau` | size of the torque about the axis | `N*m` |
| `r` | distance from the axis to where the force acts | `m` |
| `F` | size of the force | `N` |
| `theta` | angle between the force and the line from the axis | `rad` |

- **Conditions:** `r >= 0`; `F >= 0`; `theta >= 0`; `theta <= pi`
- **Assumes:** the force acts in a plane at right angles to the axis
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Torque measures how strongly a force tries to turn something about an axis. Pushing farther from the axis, or closer to a right angle, gives more torque.

## Worked example

You push at right angles on a spanner, 0.20 m from the bolt, with 50 N (made-up values). The torque is `0.20 × 50 × sin 90° = 10 N·m`.

## When it works

This gives the size of the torque. Choose one direction of turning as positive when you add torques. Always say which axis you're using.

## Common mistakes

- Leaving out the angle.
- Adding torques measured about different axes.
- Calling the unit joules. Torque and energy have the same dimension, but they aren't the same thing.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Statics](../../../../fields/field_statics.md)
- **Used to derive:** [Bearing friction (Petrov)](../../../materials_and_solid_mechanics/wear_and_lubrication/petrov_bearing_torque/petrov_bearing_torque.md)
- **Used in results:** [Disc brake: braking torque](../../../../objects/disc_brake/results/disc_brake_torque/disc_brake_torque.md)
- **Related:** [Newton's second law for rotation](../rotational_second_law/rotational_second_law.md), [Muscle force at a joint](../../../biophysics/body_mechanics/muscle_force_at_joint/muscle_force_at_joint.md), [Balanced torques](../../statics/torque_equilibrium/torque_equilibrium.md), [Torque on a current loop in a magnetic field](../../../electromagnetism/magnetism/dipole_torque/dipole_torque.md)
- **Situations:** [Brake pad and disc: Braking](../../../../objects/disc_brake/situations/disc_brake_braking.md), [Ladder against a wall: At rest](../../../../objects/ladder/situations/ladder_at_rest.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Brake pad and disc](../../../../objects/disc_brake/disc_brake.md), [Ladder against a wall](../../../../objects/ladder/ladder.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-6-torque>: Torque from a force, its distance and its angle
<!-- END GENERATED: links -->
