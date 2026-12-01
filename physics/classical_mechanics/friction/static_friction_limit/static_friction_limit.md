---
tags: [rule, experimental]
---

# Maximum static friction

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
f_max = mu_s * N
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_max` | largest possible static friction | `N` |
| `mu_s` | measured coefficient of static friction | none |
| `N` | normal force | `N` |

- **Conditions:** `mu_s >= 0`; `N >= 0`
- **Assumes:** dry surfaces that aren't sliding past each other; mu_s was measured for these surfaces
- **Doesn't apply to:** surfaces already sliding; lubricated surfaces
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Static friction stops surfaces from starting to slide. It's only as large as it needs to be, up to this limit. If keeping the object still would need more than `f_max`, it slides.

## Worked example

A box has a normal force of 20 N, and `μ_s = 0.50` (made-up values). Static friction can be anything up to `0.50 × 20 = 10 N`. If you push the box sideways with 6 N and it stays still, friction is 6 N.

## When it works

Use it for dry surfaces that aren't sliding. It's an approximation based on experiments. Dirt, water, surface texture and other conditions can change `μ_s`.

## Common mistakes

- Assuming static friction always equals `f_max`.
- Using weight instead of the normal force.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Friction](../friction.md)
- **Also in:** [Materials and solid mechanics](../../../materials_and_solid_mechanics/materials_and_solid_mechanics.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Tribology](../../../../fields/field_tribology.md), [Statics](../../../../fields/field_statics.md)
- **Used to derive:** [Angle where sliding starts](../sliding_angle/sliding_angle.md), [Flat-road cornering limit](../../vehicle_dynamics/cornering_limit/cornering_limit.md)
- **Related:** [Rope or belt around a drum](../belt_friction/belt_friction.md), [Kinetic friction](../kinetic_friction/kinetic_friction.md), [Rolling without slipping](../../rotational_motion/rolling_without_slipping/rolling_without_slipping.md), [Braking distance](../../vehicle_dynamics/braking_distance/braking_distance.md), [Driving force from engine torque](../../vehicle_dynamics/wheel_drive_force/wheel_drive_force.md)
- **Situations:** [Box on a ramp: At rest](../../../../objects/box_on_ramp/situations/box_on_ramp_at_rest.md), [Car: Driving at a steady speed](../../../../objects/car/situations/car_steady_speed.md), [Car: Braking](../../../../objects/car/situations/car_braking.md), [Car: Steady cornering](../../../../objects/car/situations/car_cornering.md), [Ladder against a wall: At rest](../../../../objects/ladder/situations/ladder_at_rest.md)
- **Objects:** [Box on a ramp](../../../../objects/box_on_ramp/box_on_ramp.md), [Car](../../../../objects/car/car.md), [Ladder against a wall](../../../../objects/ladder/ladder.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-2-friction>: The limit on static friction, and that friction formulas are approximate
<!-- END GENERATED: links -->
