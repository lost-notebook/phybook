---
tags: [rule, derived]
---

# Angle where sliding starts

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
tan(theta) = mu_s
```

| Symbol | Meaning | Unit |
|---|---|---|
| `theta` | slope angle where the object is about to slide | `rad` |
| `mu_s` | coefficient of static friction | none |

- **Conditions:** `theta >= 0`; `theta < pi/2`; `mu_s >= 0`
- **Assumes:** the object is still, but about to slide; weight, normal force and friction are the only forces; flat slope
- **Doesn't apply to:** objects that tip first
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As a slope gets steeper, an object on it eventually starts to slide. Just before it does, the tangent of the angle equals the coefficient of static friction. **The object's mass doesn't matter.**

## Worked example

If `μ_s = 0.50` (made-up value), a box is about to slide at an angle of about 27°, because `tan 27° ≈ 0.51`.

## When it works

Use it for a still object on a flat, dry slope when nothing else pushes or pulls it. The object could tip over before it slides, which this doesn't cover.

## Common mistakes

- Using it for an object that's already sliding.
- Assuming every object slides before it tips over.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Friction](../friction.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Tribology](../../../../fields/field_tribology.md), [Statics](../../../../fields/field_statics.md)
- **Builds on:** [Weight on a slope](../../forces/weight_on_slope/weight_on_slope.md), [Normal force on a slope](../../forces/slope_normal_force/slope_normal_force.md), [Maximum static friction](../static_friction_limit/static_friction_limit.md), [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md)
- **Related:** [Angle where an object tips](../../statics/tipping_angle/tipping_angle.md)
- **Situations:** [Box on a ramp: At rest](../../../../objects/box_on_ramp/situations/box_on_ramp_at_rest.md)
- **Objects:** [Box on a ramp](../../../../objects/box_on_ramp/box_on_ramp.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-2-friction>: Friction on a slope, and how its angle relates to the coefficient of friction
<!-- END GENERATED: links -->
