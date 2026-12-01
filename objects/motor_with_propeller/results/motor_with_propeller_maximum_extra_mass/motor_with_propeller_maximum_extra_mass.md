---
tags: [result, derived]
---

# Motor with propeller: maximum extra mass

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
x_max = T_max / g - m_unit
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x_max` | largest extra mass it can hover with | `kg` |
| `T_max` | maximum thrust in the actual conditions | `N` |
| `g` | strength of gravity | `m/s^2` |
| `m_unit` | mass of the unit without extra load | `kg` |

- **Conditions:** `T_max > 0`; `g > 0`; `m_unit > 0`
- **Assumes:** steady hover at maximum thrust; weight and thrust are the only vertical forces; airflow on the body is very small or already included in the thrust; the load doesn't change the maximum thrust
- **Doesn't apply to:** climbing from rest at the limit; safe load limits; loads that reduce the maximum thrust
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the most extra mass the unit can carry and still hover. At that point it's using **all** its thrust, so nothing is left to climb from rest.

Lean also proves that for any extra mass `x ≥ 0`, maximum thrust is at least the total weight **exactly when** `x ≤ x_max`.

## Worked example

The unit has a mass of 1.2 kg and can make 20 N of thrust, where `g = 9.81 m/s²` (made-up values). Its hover limit is `20 / 9.81 − 1.2 ≈ 0.84 kg`.

## When it works

Use the maximum thrust for the actual propeller, motor, battery and air. A load can also block the airflow and reduce thrust. To climb from rest or control the unit, you need spare thrust, so the load must be lighter than this limit. If the result is negative, the unit can't lift even itself.

## Common mistakes

- Treating the hover limit as a safe working load.
- Using maximum thrust from a different battery or air density.
- Forgetting that `m_unit` includes the battery, motor, propeller and frame.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Motor with propeller](../../motor_with_propeller.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Weight](../../../../physics/classical_mechanics/forces/weight/weight.md), [Motor with propeller: hover condition](../motor_with_propeller_hover_condition/motor_with_propeller_hover_condition.md)
- **Related:** [Motor with propeller: full-power thrust](../motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)
- **Situations:** [Motor with propeller: Hovering away from the ground](../../situations/motor_with_propeller_hovering.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-4-mass-and-weight>: Weight as mass times the acceleration due to gravity
- <https://openstax.org/books/university-physics-volume-1/pages/5-3-newtons-second-law>: Balancing the forces on an object that isn't accelerating
<!-- END GENERATED: links -->
