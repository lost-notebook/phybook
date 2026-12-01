---
tags: [rule, derived]
---

# Position with constant acceleration

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
x = x_0 + v_0 * t + a * t**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x` | position at time t | `m` |
| `x_0` | position at time zero | `m` |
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

This gives an object's position when its acceleration is constant. Lean proves it from the definition of velocity and the rule for velocity with constant acceleration.

## Worked example

A car starts from position 0 at 5.0 m/s and accelerates at 2.0 m/s² for 4.0 s (made-up values). Its position is `5.0 × 4.0 + 2.0 × 4.0² / 2 = 36 m`.

## When it works

Use it only while acceleration stays constant and the motion is along one direction. For motion in two dimensions, use it for each direction separately.

## Common mistakes

- Leaving out the ½.
- Using it when the acceleration changes.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Builds on:** [Instantaneous velocity](../instantaneous_velocity/instantaneous_velocity.md), [Velocity with constant acceleration](../constant_acceleration_velocity/constant_acceleration_velocity.md)
- **Used to derive:** [Velocity and position with constant acceleration](../constant_acceleration_speed/constant_acceleration_speed.md), [Projectile motion without air drag](../projectile_motion/projectile_motion.md), [Spin with constant angular acceleration](../../rotational_motion/constant_angular_acceleration/constant_angular_acceleration.md)
- **Used in results:** [Car: total stopping distance](../../../../objects/car/results/car_stopping_distance/car_stopping_distance.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../../../objects/ball/situations/ball_thrown.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md), [Car](../../../../objects/car/car.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/3-4-motion-with-constant-acceleration>: Position with constant acceleration
<!-- END GENERATED: links -->
