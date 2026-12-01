---
tags: [rule, derived]
---

# Flat-road cornering limit

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_max = sqrt(mu_s * g * r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_max` | highest ideal cornering speed | `m/s` |
| `mu_s` | coefficient of static friction | none |
| `g` | strength of gravity | `m/s^2` |
| `r` | radius of the turn | `m` |

- **Conditions:** `mu_s > 0`; `g > 0`; `r > 0`
- **Assumes:** flat, level road; steady speed and constant radius; one friction coefficient for all the tyres; no downforce or rollover; all the available grip is used for cornering
- **Doesn't apply to:** choosing a safe speed; banked roads; braking or speeding up while turning
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

On a flat road, friction turns the car. This is the ideal speed where the car reaches its grip limit. Mass cancels out.

## Worked example

With a turn radius of 50 m, `μ_s = 0.70` and `g = 9.81 m/s²`, the limit is `√(0.70 × 9.81 × 50) ≈ 19 m/s` (made-up values).

## When it works

Braking or speeding up also uses grip, leaving less for cornering. Real tyres don't have one fixed friction coefficient. A tall vehicle may roll over first. **This is a limit, not a safe speed.**

## Common mistakes

- Driving at this speed. It leaves no spare grip.
- Using a dry-road value when the road is wet or icy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Vehicle dynamics](../vehicle_dynamics.md)
- **Fields:** [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Weight](../../forces/weight/weight.md), [Maximum static friction](../../friction/static_friction_limit/static_friction_limit.md), [Centripetal force](../../dynamics/centripetal_force/centripetal_force.md)
- **Related:** [Rollover limit on a flat turn](../rollover_limit/rollover_limit.md)
- **Situations:** [Car: Steady cornering](../../../../objects/car/situations/car_cornering.md)
- **Objects:** [Car](../../../../objects/car/car.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-3-centripetal-force>: Friction as the force that turns a car on a flat road
<!-- END GENERATED: links -->
