---
tags: [result, derived]
---

# Human arm: downward force at the elbow

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
R_e = (W_l * d_l + W_b * d_b) / d_m - W_l - W_b
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R_e` | downward push from the upper arm | `N` |
| `W_l` | load in the hand | `N` |
| `d_l` | distance from the elbow to the load's line of force | `m` |
| `W_b` | weight of the forearm and hand | `N` |
| `d_b` | distance from the elbow to that weight's line of force | `m` |
| `d_m` | distance from the elbow to the muscle's line of force | `m` |

- **Conditions:** `W_l >= 0`; `W_b >= 0`; `d_l >= 0`; `d_b >= 0`; `d_m > 0`
- **Assumes:** forearm is level and still; one upward muscle force; all forces are vertical
- **Doesn't apply to:** medical or training decisions; a moving arm
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the downward force at the elbow when the arm holds a load. A **negative** result means the elbow pushes up instead.

## Worked example

With the values from the muscle force example, the muscle pulls with 512.5 N. The elbow force is `512.5 − 50 − 20 = 442.5` N downward (made-up values).

## When it works

Use it only for this simple vertical-force model. Real elbow forces can be larger because several muscles pull at once. **Don't use it for medical or training decisions.**

## Common mistakes

- Assuming the elbow only supports the load.
- Using it while the arm is accelerating.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Human arm holding a weight](../../human_arm.md)
- **Fields:** [Biomechanics](../../../../fields/field_biomechanics.md)
- **Builds on:** [Muscle force at a joint](../../../../physics/biophysics/body_mechanics/muscle_force_at_joint/muscle_force_at_joint.md), [Balanced forces](../../../../physics/classical_mechanics/statics/force_equilibrium/force_equilibrium.md)
- **Situations:** [Human arm holding a weight: Holding a weight still](../../situations/human_arm_holding.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-2-examples-of-static-equilibrium>: A forearm held by a muscle
<!-- END GENERATED: links -->
