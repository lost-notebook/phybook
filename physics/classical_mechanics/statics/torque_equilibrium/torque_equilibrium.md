---
tags: [rule, derived]
---

# Balanced torques

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
sum of all outside torques about an axis = 0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau_j` | outside torque j about the axis, with its sign | `N*m` |

- **Assumes:** rigid object that isn't changing its spin; fixed axis
- **Doesn't apply to:** objects changing their spin
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If a rigid object isn't starting to turn, the outside torques on it balance. If the forces also balance, you can use **any** axis. Choosing one where an unknown force acts makes its torque zero.

## Worked example

On a seesaw, a 300 N child 2.0 m from the pivot balances a 400 N child 1.5 m away on the other side, because `300 × 2.0 = 400 × 1.5` (made-up values).

## When it works

Measure every torque about the same axis. The proof is for a fixed axis. Use any other axis only when the forces also balance.

## Common mistakes

- Changing the axis halfway through.
- Leaving out the object's own weight.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Statics](../statics.md)
- **Fields:** [Statics](../../../../fields/field_statics.md)
- **Builds on:** [Newton's second law for rotation](../../rotational_motion/rotational_second_law/rotational_second_law.md)
- **Used to derive:** [Muscle force at a joint](../../../biophysics/body_mechanics/muscle_force_at_joint/muscle_force_at_joint.md), [Ideal lever](../lever/lever.md), [Angle where an object tips](../tipping_angle/tipping_angle.md), [Rollover limit on a flat turn](../../vehicle_dynamics/rollover_limit/rollover_limit.md), [Weight transfer while braking](../../vehicle_dynamics/weight_transfer/weight_transfer.md)
- **Used in results:** [Ladder: friction needed](../../../../objects/ladder/results/ladder_friction/ladder_friction.md)
- **Related:** [Torque](../../rotational_motion/torque/torque.md), [Balanced forces](../force_equilibrium/force_equilibrium.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Human arm holding a weight: Holding a weight still](../../../../objects/human_arm/situations/human_arm_holding.md), [Ladder against a wall: At rest](../../../../objects/ladder/situations/ladder_at_rest.md), [Loaded shelf: Carrying an even load](../../../../objects/loaded_shelf/situations/loaded_shelf_even_load.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md), [Human arm holding a weight](../../../../objects/human_arm/human_arm.md), [Ladder against a wall](../../../../objects/ladder/ladder.md), [Loaded shelf](../../../../objects/loaded_shelf/loaded_shelf.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-1-conditions-for-static-equilibrium>: Balancing forces and torques
<!-- END GENERATED: links -->
