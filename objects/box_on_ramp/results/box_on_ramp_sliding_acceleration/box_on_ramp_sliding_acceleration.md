---
tags: [result, derived]
---

# Box on a ramp: acceleration while sliding down

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
a = g * (sin(theta) - mu_k * cos(theta))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a` | acceleration down the ramp | `m/s^2` |
| `g` | strength of gravity | `m/s^2` |
| `theta` | ramp angle from horizontal | `rad` |
| `mu_k` | coefficient of kinetic friction | none |

- **Conditions:** `g > 0`; `theta >= 0`; `theta < pi/2`; `mu_k >= 0`
- **Assumes:** sliding down a flat, dry ramp that doesn't move; weight, normal force and friction are the only forces
- **Doesn't apply to:** sliding up the ramp; a box at rest
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the box's acceleration as it slides down. **Its mass cancels out**, so it doesn't matter in this model. If the result is negative, the box is slowing down.

## Worked example

A box slides down a 30° ramp, where `μ_k = 0.30` and `g = 9.81 m/s²` (made-up values). Its acceleration is `9.81 × (sin 30° − 0.30 × cos 30°) ≈ 2.4 m/s²`.

## When it works

Use it only while the box slides **down**. If it stops, use the situation where it's at rest to check whether it stays still.

## Common mistakes

- Using it for a box sliding up.
- Using the static friction coefficient for a sliding box.
- Using a negative result after the box has stopped.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Box on a ramp](../../box_on_ramp.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Tribology](../../../../fields/field_tribology.md)
- **Builds on:** [Weight](../../../../physics/classical_mechanics/forces/weight/weight.md), [Weight on a slope](../../../../physics/classical_mechanics/forces/weight_on_slope/weight_on_slope.md), [Normal force on a slope](../../../../physics/classical_mechanics/forces/slope_normal_force/slope_normal_force.md), [Kinetic friction](../../../../physics/classical_mechanics/friction/kinetic_friction/kinetic_friction.md), [Newton's second law](../../../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md)
- **Situations:** [Box on a ramp: Sliding down](../../situations/box_on_ramp_sliding_down.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-2-friction>: Forces on an object sliding down a slope with friction
<!-- END GENERATED: links -->
