---
tags: [rule, definition]
---

# Instantaneous velocity

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
v(t) = dx/dt
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | velocity at time t | `m/s` |
| `x` | position at time t | `m` |
| `t` | time | `s` |

- **Assumes:** position changes smoothly enough to have a velocity at every moment
- **Doesn't apply to:** instant jumps in velocity
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Instantaneous velocity is how fast position is changing at one moment. It's the slope of a graph of position against time.

## Worked example

If `x = 3t²`, with `x` in metres and `t` in seconds, then `v = 6t`. At 2 s, the velocity is 12 m/s (made-up motion).

## When it works

Use it when position changes smoothly. In the Lean formula, position must have this derivative **at every moment**. It doesn't cover a sharp change in velocity, such as in an ideal instant collision.

## Common mistakes

- Using average velocity when you need the velocity at one moment.
- Dropping the sign. Speed is the size of velocity.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Used to derive:** [Centripetal acceleration](../centripetal_acceleration/centripetal_acceleration.md), [Position with constant acceleration](../constant_acceleration_position/constant_acceleration_position.md), [Simple harmonic motion](../../oscillations/simple_harmonic_motion/simple_harmonic_motion.md), [Speed of a point on a spinning object](../../rotational_motion/tangential_speed/tangential_speed.md)
- **Related:** [Average velocity](../average_velocity/average_velocity.md), [Instantaneous acceleration](../instantaneous_acceleration/instantaneous_acceleration.md), [Angular velocity](../../rotational_motion/angular_velocity/angular_velocity.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/3-2-instantaneous-velocity-and-speed>: Velocity at one moment as the derivative of position
<!-- END GENERATED: links -->
