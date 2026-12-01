---
tags: [rule, derived]
---

# Push from the ground on a moving body

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
N_g = m * (g + a)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `N_g` | total upward push from the ground | `N` |
| `m` | body mass | `kg` |
| `g` | strength of gravity | `m/s^2` |
| `a` | upward acceleration of the body's centre of mass | `m/s^2` |

- **Conditions:** `m > 0`; `g > 0`; `a >= -g`
- **Assumes:** level ground; weight and the ground's push are the only vertical forces
- **Doesn't apply to:** forces inside joints; jumping, after the feet leave the ground
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When your body accelerates upward, such as as you start to jump, the ground pushes with **more than your weight**. If you quickly bend your knees, it can push with less. What matters is the acceleration of your body's centre of mass.

## Worked example

A 70 kg person accelerates upward at 3.0 m/s², with `g = 9.81 m/s²` (made-up values). The ground pushes with `70 × (9.81 + 3.0) ≈ 897 N`.

## When it works

It gives the total upward push at one moment, across both feet if both are down. The ground can't pull, so `N_g` can't be negative. It doesn't give the force inside a joint.

## Common mistakes

- Using only foot acceleration.
- Treating this as the force inside a knee or hip.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Body mechanics](../body_mechanics.md)
- **Fields:** [Biomechanics](../../../../fields/field_biomechanics.md), [Dynamics](../../../../fields/field_dynamics.md)
- **Builds on:** [Weight](../../../classical_mechanics/forces/weight/weight.md), [Newton's second law](../../../classical_mechanics/dynamics/newton_second_law/newton_second_law.md)
- **Related:** [Ground support](../../../classical_mechanics/forces/ground_support/ground_support.md), [Load factor (g-force)](../../../classical_mechanics/forces/load_factor/load_factor.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-6-common-forces>: Normal force and weight
- <https://openstax.org/books/university-physics-volume-1/pages/5-3-newtons-second-law>: Newton's second law
<!-- END GENERATED: links -->
