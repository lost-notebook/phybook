---
tags: [rule, derived]
---

# Rollover limit on a flat turn

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
a_y = g * t / (2 * h)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a_y` | sideways acceleration when the inside wheels are about to lift | `m/s^2` |
| `g` | strength of gravity | `m/s^2` |
| `t` | distance between the left and right wheels | `m` |
| `h` | height of the centre of mass above the road | `m` |

- **Conditions:** `g > 0`; `t > 0`; `h > 0`
- **Assumes:** flat, level road; rigid vehicle in a steady turn; centre of mass midway between the left and right wheels; tyres don't slide first
- **Doesn't apply to:** safety checks; sudden steering, bumps or kerbs
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a turn, load moves to the outside wheels. At this sideways acceleration, the inside wheels have no load and are about to lift. A **wide, low** vehicle has a higher limit. Lean balances torques about the centre of mass.

## Worked example

With `t = 1.5 m` and `h = 0.60 m`, the limit is `9.81 × 1.5 / (2 × 0.60) ≈ 12 m/s²`, where `g = 9.81 m/s²` (made-up values).

## When it works

Real vehicles can roll over below this limit, because their bodies lean and their suspension and tyres move. Bumps, kerbs and sudden steering also matter. **Don't use this as a safety check.**

## Common mistakes

- Ignoring roof loads or passengers, which can raise the centre of mass.
- Treating it as a safe limit.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Vehicle dynamics](../vehicle_dynamics.md)
- **Fields:** [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Weight](../../forces/weight/weight.md), [Balanced forces](../../statics/force_equilibrium/force_equilibrium.md), [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md), [Balanced torques](../../statics/torque_equilibrium/torque_equilibrium.md)
- **Related:** [Angle where an object tips](../../statics/tipping_angle/tipping_angle.md), [Flat-road cornering limit](../cornering_limit/cornering_limit.md)
- **Situations:** [Car: Steady cornering](../../../../objects/car/situations/car_cornering.md)
- **Objects:** [Car](../../../../objects/car/car.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-1-conditions-for-static-equilibrium>: Balancing forces and torques
<!-- END GENERATED: links -->
