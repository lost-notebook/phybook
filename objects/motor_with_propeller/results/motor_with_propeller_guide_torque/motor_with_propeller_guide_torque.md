---
tags: [result, derived]
---

# Motor with propeller: guide torque

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
tau_g = Q
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau_g` | size of the guide's torque on the motor body | `N*m` |
| `Q` | size of the air's torque on the propeller | `N*m` |

- **Conditions:** `Q >= 0`
- **Assumes:** steady spin; the motor body doesn't turn; no other outside torque; airflow puts no torque on the body
- **Doesn't apply to:** a propeller changing speed; a unit without a guide
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As the motor turns the propeller one way, the propeller turns the motor's body the other way. The guide stops the body from turning. At a steady spin, its torque is the same size as the air's torque on the propeller.

The proof balances the torques on the **spinning parts** and the **motor body** separately. `tau_m` is the total torque the body puts on the spinning parts, including friction between them. The spinning parts put an equal and opposite torque on the body.

## Worked example

The air's torque on the propeller is 0.23 N·m (made-up value). At a steady spin, the guide must supply 0.23 N·m.

## When it works

Use it at a steady spin. If the propeller speeds up or slows down, the motor's torque changes too, so the guide torque may not equal `Q`. Swirling air on the body can also change the result.

## Common mistakes

- Using it while the propeller is changing speed.
- Assuming a free-flying unit has a guide. Without one, something else must balance this torque, such as another propeller spinning the opposite way.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Motor with propeller](../../motor_with_propeller.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Newton's second law for rotation](../../../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md)
- **Related:** [Propeller torque](../../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Newton's third law](../../../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md)
- **Situations:** [Motor with propeller: On the ground](../../situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../situations/motor_with_propeller_descending.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-7-newtons-second-law-for-rotation>: Adding torques for a rigid body turning about a fixed axis
- <https://openstax.org/books/university-physics-volume-1/pages/5-5-newtons-third-law>: Two objects push on each other equally hard, in opposite directions
<!-- END GENERATED: links -->
