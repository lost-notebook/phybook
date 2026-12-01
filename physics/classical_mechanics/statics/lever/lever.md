---
tags: [rule, derived]
---

# Ideal lever

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F_e * d_e = F_l * d_l
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_e` | force you apply | `N` |
| `d_e` | distance from the pivot to the line of your force, measured at right angles | `m` |
| `F_l` | load | `N` |
| `d_l` | distance from the pivot to the line of the load, measured at right angles | `m` |

- **Conditions:** `d_e > 0`; `d_l > 0`
- **Assumes:** balanced lever; no friction at the pivot; the lever's own weight has no effect; the force and load try to turn it in opposite directions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A longer distance from the pivot lets a small force balance a large load. It doesn't create energy, because the smaller force has to move farther.

## Worked example

A 600 N load is 0.20 m from the pivot, and you push 1.2 m from it (made-up values). You need `600 × 0.20 / 1.2 = 100 N`.

## When it works

Measure both distances at right angles to the line of each force. If the lever is heavy, include its weight.

## Common mistakes

- Measuring along the lever when the force is at an angle.
- Measuring from the end instead of the pivot.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Statics](../statics.md)
- **Fields:** [Statics](../../../../fields/field_statics.md), [Biomechanics](../../../../fields/field_biomechanics.md)
- **Builds on:** [Balanced torques](../torque_equilibrium/torque_equilibrium.md)
- **Related:** [Muscle force at a joint](../../../biophysics/body_mechanics/muscle_force_at_joint/muscle_force_at_joint.md)
- **Situations:** [Human arm holding a weight: Holding a weight still](../../../../objects/human_arm/situations/human_arm_holding.md)
- **Objects:** [Human arm holding a weight](../../../../objects/human_arm/human_arm.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-1-conditions-for-static-equilibrium>: Balancing forces and torques
<!-- END GENERATED: links -->
