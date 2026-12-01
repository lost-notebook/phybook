---
tags: [rule, derived]
---

# Braking distance

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d = v**2 / (2 * mu * g)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d` | distance from the start of braking to a stop | `m` |
| `v` | speed when braking starts | `m/s` |
| `mu` | braking friction coefficient between the tyres and road | none |
| `g` | strength of gravity | `m/s^2` |

- **Conditions:** `v >= 0`; `mu > 0`; `g > 0`
- **Assumes:** level, straight road; all tyres use the same constant friction coefficient; air drag and rolling resistance can be ignored
- **Doesn't apply to:** choosing a safe following distance; slopes
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Braking distance grows with the **square of speed**, so doubling the speed makes it four times longer. In this ideal model, mass cancels out.

## Worked example

A car brakes from 20 m/s with `μ = 0.70` and `g = 9.81 m/s²` (made-up values). It needs `20² / (2 × 0.70 × 9.81) ≈ 29 m` to stop.

## When it works

It doesn't include the driver's reaction time. Real braking changes with tyres, brakes, temperature and the road. **Don't use it to choose a safe following distance.**

## Common mistakes

- Leaving out reaction distance.
- Using a dry-road value in rain or on ice.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Vehicle dynamics](../vehicle_dynamics.md)
- **Fields:** [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md), [Kinematics](../../../../fields/field_kinematics.md)
- **Builds on:** [Weight](../../forces/weight/weight.md), [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md), [Velocity and position with constant acceleration](../../motion/constant_acceleration_speed/constant_acceleration_speed.md)
- **Used in results:** [Car: total stopping distance](../../../../objects/car/results/car_stopping_distance/car_stopping_distance.md)
- **Related:** [Kinetic friction](../../friction/kinetic_friction/kinetic_friction.md), [Maximum static friction](../../friction/static_friction_limit/static_friction_limit.md)
- **Situations:** [Car: Braking](../../../../objects/car/situations/car_braking.md)
- **Objects:** [Car](../../../../objects/car/car.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-2-friction>: Friction formulas
- <https://openstax.org/books/university-physics-volume-1/pages/3-4-motion-with-constant-acceleration>: Stopping with constant acceleration
<!-- END GENERATED: links -->
