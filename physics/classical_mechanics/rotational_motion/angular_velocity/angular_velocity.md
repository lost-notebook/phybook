---
tags: [rule, definition]
---

# Angular velocity

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
omega(t) = d(theta)/dt
```

| Symbol | Meaning | Unit |
|---|---|---|
| `omega` | angular velocity at time t | `rad/s` |
| `theta` | angle at time t | `rad` |
| `t` | time | `s` |

- **Assumes:** turning about a fixed axis; the angle changes smoothly
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Angular velocity is how fast an angle changes. Its sign shows the direction of turning.

## Worked example

If `θ = 3t`, with `θ` in radians and `t` in seconds, the angular velocity is always 3 rad/s (made-up motion).

## When it works

Use it for an object turning smoothly about a fixed axis. Let the angle keep increasing past a full turn, instead of resetting it to zero.

## Common mistakes

- Using degrees in formulas that need radians.
- Letting the angle jump from 2π back to 0.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Kinematics](../../../../fields/field_kinematics.md)
- **Used to derive:** [Spin with constant angular acceleration](../constant_angular_acceleration/constant_angular_acceleration.md), [Speed of a point on a spinning object](../tangential_speed/tangential_speed.md)
- **Related:** [Instantaneous velocity](../../motion/instantaneous_velocity/instantaneous_velocity.md), [Angular acceleration](../angular_acceleration/angular_acceleration.md), [Angular speed from turns per second](../spin_rate/spin_rate.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-1-rotational-variables>: Angular velocity as the derivative of angle
<!-- END GENERATED: links -->
