---
tags: [rule, derived]
---

# Muscle force at a joint

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F_m = (W_l * d_l + W_b * d_b) / d_m
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_m` | muscle force | `N` |
| `W_l` | load being held | `N` |
| `d_l` | distance from the joint to the load's line of force, measured at right angles | `m` |
| `W_b` | weight of the body part | `N` |
| `d_b` | distance from the joint to the body part's line of weight, measured at right angles | `m` |
| `d_m` | distance from the joint to the muscle's line of pull, measured at right angles | `m` |

- **Conditions:** `W_l >= 0`; `W_b >= 0`; `d_l >= 0`; `d_b >= 0`; `d_m > 0`
- **Assumes:** body part isn't moving; one muscle acts, and no other torque matters; the muscle turns the joint the opposite way to the load and body part
- **Doesn't apply to:** several muscles sharing the load; medical or training advice
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Muscles often pull close to a joint, so they may need to make **much more force** than the load they hold. Lean balances torques about the joint. Choosing the joint as the axis means the force at the joint makes no torque.

## Worked example

You hold a 50 N load 0.35 m from your elbow. Your forearm weighs 20 N, acting 0.15 m away, and the muscle acts 0.040 m away. The muscle force is `(50 × 0.35 + 20 × 0.15) / 0.040 ≈ 510 N` (made-up values).

## When it works

Real joints often use several muscles, including ones that pull against each other. Those distances also change as the joint moves. **This isn't medical or training advice.**

## Common mistakes

- Measuring along the bone when a force is at an angle.
- Forgetting the body part's own weight.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Body mechanics](../body_mechanics.md)
- **Fields:** [Biomechanics](../../../../fields/field_biomechanics.md), [Statics](../../../../fields/field_statics.md)
- **Builds on:** [Balanced torques](../../../classical_mechanics/statics/torque_equilibrium/torque_equilibrium.md)
- **Used in results:** [Human arm: downward force at the elbow](../../../../objects/human_arm/results/human_arm_elbow_force/human_arm_elbow_force.md)
- **Related:** [Ideal lever](../../../classical_mechanics/statics/lever/lever.md), [Torque](../../../classical_mechanics/rotational_motion/torque/torque.md)
- **Situations:** [Human arm holding a weight: Holding a weight still](../../../../objects/human_arm/situations/human_arm_holding.md)
- **Objects:** [Human arm holding a weight](../../../../objects/human_arm/human_arm.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-2-examples-of-static-equilibrium>: Balancing torques, including a forearm held by a muscle
<!-- END GENERATED: links -->
