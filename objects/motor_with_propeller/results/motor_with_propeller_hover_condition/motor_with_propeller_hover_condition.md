---
tags: [result, derived]
---

# Motor with propeller: hover condition

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T = W
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | thrust | `N` |
| `W` | weight of everything being lifted | `N` |

- **Conditions:** `T > 0`; `W > 0`
- **Assumes:** steady hover; weight and thrust are the only vertical forces; airflow on the body is very small or already included in the thrust
- **Doesn't apply to:** speeding up or slowing down; moving when there is air drag
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

To hover steadily, thrust must equal the weight of everything being lifted. The unit isn't accelerating, so the forces must balance.

## Worked example

The unit and its load weigh 11.8 N (made-up value). It needs 11.8 N of thrust to hover.

## When it works

Use it for a steady hover when nothing else pushes the unit up or down. If airflow pushes the body down and the thrust doesn't already include this, thrust must balance that force too.

## Common mistakes

- Leaving the extra load out of the weight.
- Thinking `T = W` always means hovering. The unit could also be moving at a steady speed if there's no air drag.
- Assuming this means the unit is stable.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Motor with propeller](../../motor_with_propeller.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Newton's second law](../../../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md)
- **Used in results:** [Motor with propeller: ideal hover power](../motor_with_propeller_hover_power/motor_with_propeller_hover_power.md), [Motor with propeller: maximum extra mass](../motor_with_propeller_maximum_extra_mass/motor_with_propeller_maximum_extra_mass.md)
- **Related:** [Weight](../../../../physics/classical_mechanics/forces/weight/weight.md)
- **Situations:** [Motor with propeller: Hovering away from the ground](../../situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../situations/motor_with_propeller_hovering_near_ground.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-3-newtons-second-law>: Balancing the forces on an object that isn't accelerating
<!-- END GENERATED: links -->
