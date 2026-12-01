---
tags: [result, derived]
---

# Car: total stopping distance

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d_total = v * t_r + v**2 / (2 * mu * g)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d_total` | total stopping distance | `m` |
| `v` | starting speed | `m/s` |
| `t_r` | time before braking starts | `s` |
| `mu` | braking friction coefficient between the tyres and road | none |
| `g` | strength of gravity | `m/s^2` |

- **Conditions:** `v >= 0`; `t_r >= 0`; `mu > 0`; `g > 0`
- **Assumes:** constant speed before braking starts; straight, level road; full, constant braking as soon as braking starts; air drag and rolling resistance ignored
- **Doesn't apply to:** choosing a safe following distance
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A car keeps moving before braking starts. This adds that distance to the braking distance. In this rule, `t_r` includes the driver's reaction and any delay in the brakes.

## Worked example

At 20 m/s, with `t_r = 1.5 s`, `μ = 0.70` and `g = 9.81 m/s²`, the distance is `20 × 1.5 + 20² / (2 × 0.70 × 9.81) ≈ 59 m` (made-up values).

## When it works

Reaction time varies a lot, and tired or distracted drivers react more slowly. Brakes also take time to reach full force. **Leave much more space than this ideal result.**

## Common mistakes

- Using only the braking distance.
- Using this result to choose a following distance.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Car](../../car.md)
- **Fields:** [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Position with constant acceleration](../../../../physics/classical_mechanics/motion/constant_acceleration_position/constant_acceleration_position.md), [Braking distance](../../../../physics/classical_mechanics/vehicle_dynamics/braking_distance/braking_distance.md)
- **Situations:** [Car: Braking](../../situations/car_braking.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/3-4-motion-with-constant-acceleration>: Reaction distance and stopping distance
<!-- END GENERATED: links -->
