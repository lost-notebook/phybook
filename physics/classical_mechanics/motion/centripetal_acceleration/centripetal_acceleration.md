---
tags: [rule, derived]
---

# Centripetal acceleration

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
a_c = v**2 / r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a_c` | size of the acceleration toward the centre | `m/s^2` |
| `v` | constant speed | `m/s` |
| `r` | radius of the circle | `m` |

- **Conditions:** `r > 0`; `v >= 0`
- **Assumes:** circular motion at constant speed
- **Doesn't apply to:** the whole acceleration when speed is changing
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An object moving in a circle always changes direction, so it accelerates even at constant speed. This acceleration points toward the centre.

Lean takes derivatives of circular motion to find the velocity and acceleration, then proves the formula for the size of the acceleration.

## Worked example

A toy car goes round a circle with a radius of 2.0 m at 4.0 m/s (made-up values). Its acceleration is `4.0² / 2.0 = 8.0 m/s²`, toward the centre.

## When it works

The proof is for a circle at constant speed. If the speed changes, there's also acceleration along the path, so this gives only the part toward the centre.

## Common mistakes

- Saying there's no acceleration because the speed is constant.
- Pointing it outward. Centripetal acceleration points **toward** the centre.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md), [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Builds on:** [Instantaneous velocity](../instantaneous_velocity/instantaneous_velocity.md), [Instantaneous acceleration](../instantaneous_acceleration/instantaneous_acceleration.md)
- **Used to derive:** [Centripetal force](../../dynamics/centripetal_force/centripetal_force.md)
- **Related:** [Speed of a point on a spinning object](../../rotational_motion/tangential_speed/tangential_speed.md)
- **Situations:** [Car: Steady cornering](../../../../objects/car/situations/car_cornering.md)
- **Objects:** [Car](../../../../objects/car/car.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/4-4-uniform-circular-motion>: Centripetal acceleration in circular motion
<!-- END GENERATED: links -->
