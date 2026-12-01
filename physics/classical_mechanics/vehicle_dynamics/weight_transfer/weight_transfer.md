---
tags: [rule, derived]
---

# Weight transfer while braking

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
dN = m * a_b * h / L
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dN` | load moved from the rear wheels to the front wheels | `N` |
| `m` | vehicle mass | `kg` |
| `a_b` | size of the braking acceleration | `m/s^2` |
| `h` | height of the centre of mass above the road | `m` |
| `L` | distance between the front and rear axles | `m` |

- **Conditions:** `m > 0`; `a_b >= 0`; `h > 0`; `L > 0`
- **Assumes:** level road; steady braking without the vehicle starting to pitch; rigid vehicle; braking forces act at road level; no forces from the air
- **Doesn't apply to:** wheels lifting off the road; the moment just after braking starts
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Braking puts more load on the front wheels and less on the rear wheels. **The total weight doesn't change.** Braking forces act at the road, below the centre of mass. Their torque is balanced by moving load from the rear wheels to the front. Lean balances torques **about the centre of mass**.

## Worked example

A 1200 kg car brakes at 6.0 m/s². With `h = 0.50 m` and `L = 2.5 m`, the load that moves is `1200 × 6.0 × 0.50 / 2.5 = 1440 N` (made-up values).

## When it works

Use it during steady braking. Just after braking starts, the suspension is still moving, so the load can be different. If the rear load reaches zero, the rear wheels lift and this no longer applies.

## Common mistakes

- Thinking the car gets heavier.
- Finding torques about the road without allowing for the car's acceleration.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Vehicle dynamics](../vehicle_dynamics.md)
- **Fields:** [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md), [Balanced forces](../../statics/force_equilibrium/force_equilibrium.md), [Balanced torques](../../statics/torque_equilibrium/torque_equilibrium.md)
- **Situations:** [Car: Braking](../../../../objects/car/situations/car_braking.md)
- **Objects:** [Car](../../../../objects/car/car.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-1-conditions-for-static-equilibrium>: Balancing forces and torques
- <https://openstax.org/books/university-physics-volume-1/pages/10-7-newtons-second-law-for-rotation>: Torque and changes in rotation
<!-- END GENERATED: links -->
