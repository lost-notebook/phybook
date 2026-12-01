---
tags: [rule, definition]
---

# Angular acceleration

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
alpha(t) = d(omega)/dt
```

| Symbol | Meaning | Unit |
|---|---|---|
| `alpha` | angular acceleration at time t | `rad/s^2` |
| `omega` | angular velocity at time t | `rad/s` |
| `t` | time | `s` |

- **Assumes:** turning about a fixed axis; angular velocity changes smoothly
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Angular acceleration is how fast angular velocity changes. It's zero at a steady spin.

## Worked example

If `ω = 2t`, with `ω` in rad/s and `t` in seconds, the angular acceleration is always 2 rad/s² (made-up motion).

## When it works

Use it for an object turning smoothly about a fixed axis. If the spin and the angular acceleration have opposite signs, the spin is slowing down.

## Common mistakes

- Mixing it up with centripetal acceleration. A point on a steadily spinning wheel still has centripetal acceleration.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Kinematics](../../../../fields/field_kinematics.md)
- **Used to derive:** [Spin with constant angular acceleration](../constant_angular_acceleration/constant_angular_acceleration.md)
- **Related:** [Angular velocity](../angular_velocity/angular_velocity.md), [Instantaneous acceleration](../../motion/instantaneous_acceleration/instantaneous_acceleration.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-1-rotational-variables>: Angular acceleration as the derivative of angular velocity
<!-- END GENERATED: links -->
