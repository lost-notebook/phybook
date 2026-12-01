---
tags: [rule, derived]
---

# Velocity with constant acceleration

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v = v_0 + a * t
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | velocity at time t | `m/s` |
| `v_0` | velocity at time zero | `m/s` |
| `a` | constant acceleration | `m/s^2` |
| `t` | time since the start | `s` |

- **Assumes:** constant acceleration; motion along a straight line
- **Doesn't apply to:** changing acceleration
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

With constant acceleration, velocity changes by the same amount every second. Lean proves this from the definition of acceleration.

## Worked example

A car starts at 5.0 m/s and accelerates at 2.0 m/s² for 4.0 s (made-up values). Its velocity is `5.0 + 2.0 × 4.0 = 13 m/s`.

## When it works

Use it only while acceleration stays constant. If it changes, split the motion into parts with constant acceleration, or use calculus.

## Common mistakes

- Using it when air drag makes the acceleration change.
- Using different positive directions for velocity and acceleration.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Builds on:** [Instantaneous acceleration](../instantaneous_acceleration/instantaneous_acceleration.md)
- **Used to derive:** [Position with constant acceleration](../constant_acceleration_position/constant_acceleration_position.md), [Velocity and position with constant acceleration](../constant_acceleration_speed/constant_acceleration_speed.md), [Spin with constant angular acceleration](../../rotational_motion/constant_angular_acceleration/constant_angular_acceleration.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../../../objects/ball/situations/ball_thrown.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/3-4-motion-with-constant-acceleration>: Velocity with constant acceleration
<!-- END GENERATED: links -->
