---
tags: [rule, experimental]
---

# Kinetic friction

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
f_k = mu_k * N
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_k` | size of the friction while sliding | `N` |
| `mu_k` | measured coefficient of kinetic friction | none |
| `N` | normal force | `N` |

- **Conditions:** `mu_k >= 0`; `N >= 0`
- **Assumes:** dry surfaces sliding past each other; mu_k was measured for these surfaces
- **Doesn't apply to:** surfaces that aren't sliding; lubricated surfaces
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Kinetic friction acts between surfaces that are sliding. On each surface, it acts opposite to that surface's motion relative to the other.

## Worked example

A box slides with a normal force of 20 N, and `μ_k = 0.30` (made-up values). The friction is `0.30 × 20 = 6.0 N`.

## When it works

Use it for dry surfaces that are sliding. It's an approximation, because `μ_k` can change with speed, temperature and wear. A wheel that rolls without slipping doesn't have this kind of friction where it touches the ground.

## Common mistakes

- Using it when the surfaces aren't sliding.
- Using weight instead of the normal force.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Friction](../friction.md)
- **Also in:** [Materials and solid mechanics](../../../materials_and_solid_mechanics/materials_and_solid_mechanics.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Tribology](../../../../fields/field_tribology.md)
- **Used in results:** [Box on a ramp: acceleration while sliding down](../../../../objects/box_on_ramp/results/box_on_ramp_sliding_acceleration/box_on_ramp_sliding_acceleration.md), [Disc brake: braking torque](../../../../objects/disc_brake/results/disc_brake_torque/disc_brake_torque.md)
- **Related:** [Maximum static friction](../static_friction_limit/static_friction_limit.md), [Rolling resistance](../rolling_resistance/rolling_resistance.md), [Braking distance](../../vehicle_dynamics/braking_distance/braking_distance.md)
- **Situations:** [Box on a ramp: Sliding down](../../../../objects/box_on_ramp/situations/box_on_ramp_sliding_down.md), [Car: Braking](../../../../objects/car/situations/car_braking.md), [Brake pad and disc: Braking](../../../../objects/disc_brake/situations/disc_brake_braking.md)
- **Objects:** [Box on a ramp](../../../../objects/box_on_ramp/box_on_ramp.md), [Car](../../../../objects/car/car.md), [Brake pad and disc](../../../../objects/disc_brake/disc_brake.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-2-friction>: The kinetic friction formula, and that friction formulas are approximate
<!-- END GENERATED: links -->
