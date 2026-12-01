---
tags: [rule, derived]
---

# Velocity and position with constant acceleration

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v**2 = v_0**2 + 2 * a * (x - x_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | velocity at position x | `m/s` |
| `v_0` | starting velocity | `m/s` |
| `a` | constant acceleration | `m/s^2` |
| `x` | position | `m` |
| `x_0` | starting position | `m` |

- **Assumes:** constant acceleration; motion along a straight line
- **Doesn't apply to:** changing acceleration
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This links velocity and position when acceleration is constant, **without needing the time**.

## Worked example

A car brakes from 20 m/s with an acceleration of −5.0 m/s² (made-up values). When it stops, `0 = 20² + 2 × (−5.0) × d`, so it has travelled `d = 40 m`.

## When it works

Use it only while acceleration stays constant. It gives the square of the velocity, so work out the sign from the direction of motion.

## Common mistakes

- Forgetting that a square root can be positive or negative.
- Using the total distance travelled when the object turns around. The formula needs displacement.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Builds on:** [Velocity with constant acceleration](../constant_acceleration_velocity/constant_acceleration_velocity.md), [Position with constant acceleration](../constant_acceleration_position/constant_acceleration_position.md)
- **Used to derive:** [Work–energy theorem](../../energy/work_energy_theorem/work_energy_theorem.md), [Braking distance](../../vehicle_dynamics/braking_distance/braking_distance.md)
- **Used in results:** [Ball: bounce height without air drag](../../../../objects/ball/results/ball_bounce_height/ball_bounce_height.md), [Ball: maximum height without air drag](../../../../objects/ball/results/ball_maximum_height/ball_maximum_height.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../../../objects/ball/situations/ball_thrown.md), [Ball: Bouncing on a floor, with air drag ignored](../../../../objects/ball/situations/ball_bouncing.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/3-4-motion-with-constant-acceleration>: The link between velocity, position and constant acceleration
<!-- END GENERATED: links -->
