---
tags: [rule, law]
---

# Newton's third law

<!-- BEGIN GENERATED: facts -->
**Law**

```text
F_AB = -F_BA
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_AB` | force of A on B along one direction | `N` |
| `F_BA` | force of B on A along the same direction | `N` |

- **Assumes:** both forces are part of the same interaction
- **Doesn't apply to:** interactions where the fields carry significant momentum
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When one object pushes another, the second pushes back equally hard in the opposite direction. The two forces act on **different objects**.

For example, a propeller pushes air down, and the air pushes the propeller up. That upward push is thrust.

## Worked example

A propeller pushes air down with a force of 10 N (made-up value). If up is positive, the force on the air is −10 N and the force on the propeller is +10 N.

## When it works

It works for contact forces and other everyday forces between two objects. In some electromagnetic problems, the fields also carry momentum, so this simple form may not be enough.

## Common mistakes

- Saying the two forces cancel. They act on different objects, so they can't cancel on either one.
- Treating weight and ground support as a pair. The pair to an object's weight is its pull on the Earth.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Dynamics](../dynamics.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md)
- **Used to derive:** [Conservation of momentum for two objects](../../momentum/momentum_conservation/momentum_conservation.md)
- **Related:** [Newton's second law](../newton_second_law/newton_second_law.md), [Newton's law of gravitation](../../gravity/universal_gravitation/universal_gravitation.md), [Rotor momentum balance](../../../fluid_dynamics/rotor_momentum_theory/rotor_momentum_balance/rotor_momentum_balance.md), [Motor with propeller: guide torque](../../../../objects/motor_with_propeller/results/motor_with_propeller_guide_torque/motor_with_propeller_guide_torque.md)
- **Situations:** [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md)
- **Objects:** [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Propeller](../../../../objects/propeller/propeller.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-5-newtons-third-law>: The law, and that the two forces act on different objects
<!-- END GENERATED: links -->
