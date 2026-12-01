---
tags: [rule, derived]
---

# Simple walking speed limit

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_w = sqrt(g * L)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_w` | ideal walking speed limit | `m/s` |
| `g` | strength of gravity | `m/s^2` |
| `L` | leg length | `m` |

- **Conditions:** `g > 0`; `L > 0`
- **Assumes:** stiff leg with all the body's mass at its top; speed is for when the leg is straight up; body follows a circle around the foot; foot doesn't push against the ground for an extra lift
- **Doesn't apply to:** predicting when a person starts to run
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a simple walking model, the body swings over a stiff leg in a circle. At this speed, **weight alone provides the centripetal force**, so the ground no longer pushes on the foot. Above it, the foot would lift off. The walking Froude number is 1 here.

## Worked example

With 0.90 m legs and `g = 9.81 m/s²`, the limit is `√(9.81 × 0.90) ≈ 3.0 m/s` (made-up leg length).

## When it works

Most people start to run at a **lower** speed, often at a Froude number near 0.5. Real legs bend and push, so **this is only a rough estimate for real people**. The formula is exact only for the simple model. Race walkers can go faster: the source's 20 km record speeds are 3.9 m/s for women and 4.3 m/s for men.

## Common mistakes

- Expecting people to switch to running at exactly this speed.
- Using it as a fitness test.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Body mechanics](../body_mechanics.md)
- **Fields:** [Biomechanics](../../../../fields/field_biomechanics.md)
- **Builds on:** [Weight](../../../classical_mechanics/forces/weight/weight.md), [Centripetal force](../../../classical_mechanics/dynamics/centripetal_force/centripetal_force.md)
- **Related:** [Walking Froude number](../walking_froude_number/walking_froude_number.md)

## Sources

- <https://ocw.mit.edu/courses/res-6-011-the-art-of-insight-in-science-and-engineering-mastering-complexity-fall-2014/3bca850386a3005c22134fa62fb3bad5_MITRES_6-011F14_art_insfin.pdf>: Estimated walking speed limit from this model, real walk-to-run changes and race walking speeds (book pages 143–144, PDF pages 162–163)
- <https://openstax.org/books/university-physics-volume-1/pages/6-3-centripetal-force>: Centripetal force
<!-- END GENERATED: links -->
