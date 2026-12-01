---
tags: [rule, definition]
---

# Instantaneous acceleration

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
a(t) = dv/dt
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a` | acceleration at time t | `m/s^2` |
| `v` | velocity at time t | `m/s` |
| `t` | time | `s` |

- **Assumes:** velocity changes smoothly enough to have an acceleration at every moment
- **Doesn't apply to:** instant jumps in velocity
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Instantaneous acceleration is how fast velocity is changing at one moment. It's the slope of a graph of velocity against time.

## Worked example

If `v = 6t`, with `v` in m/s and `t` in seconds, the acceleration is always 6 m/s² (made-up motion).

## When it works

Use it when velocity changes smoothly. In the Lean formula, velocity must have this derivative at every moment.

## Common mistakes

- Thinking zero velocity means zero acceleration. A ball at the top of its flight is still accelerating downward.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Used to derive:** [Centripetal acceleration](../centripetal_acceleration/centripetal_acceleration.md), [Velocity with constant acceleration](../constant_acceleration_velocity/constant_acceleration_velocity.md), [Simple harmonic motion](../../oscillations/simple_harmonic_motion/simple_harmonic_motion.md)
- **Related:** [Average acceleration](../average_acceleration/average_acceleration.md), [Instantaneous velocity](../instantaneous_velocity/instantaneous_velocity.md), [Angular acceleration](../../rotational_motion/angular_acceleration/angular_acceleration.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/3-3-average-and-instantaneous-acceleration>: Acceleration at one moment as the derivative of velocity
<!-- END GENERATED: links -->
