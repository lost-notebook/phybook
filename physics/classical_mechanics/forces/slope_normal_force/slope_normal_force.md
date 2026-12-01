---
tags: [rule, derived]
---

# Normal force on a slope

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
N = W * cos(theta)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `N` | push from the slope | `N` |
| `W` | size of the weight | `N` |
| `theta` | slope angle from horizontal | `rad` |

- **Conditions:** `W > 0`; `theta >= 0`; `theta < pi/2`
- **Assumes:** the object stays on the slope; the slope is flat and isn't accelerating; no other force acts into or away from the slope
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The normal force is the slope's push at right angles to its surface. It balances the part of the weight pressing into the slope.

## Worked example

A box weighing 20 N is on a 30° slope (made-up values). The normal force is `20 × cos 30° ≈ 17.3 N`.

## When it works

Use it while the object stays on a flat slope and nothing else pushes it into or away from the surface. This works whether it's still or sliding.

## Common mistakes

- Assuming the normal force always equals the weight.
- Leaving out another force that pushes into or away from the slope.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Forces](../forces.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Statics](../../../../fields/field_statics.md)
- **Builds on:** [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md), [Weight on a slope](../weight_on_slope/weight_on_slope.md)
- **Used to derive:** [Angle where sliding starts](../../friction/sliding_angle/sliding_angle.md)
- **Used in results:** [Box on a ramp: acceleration while sliding down](../../../../objects/box_on_ramp/results/box_on_ramp_sliding_acceleration/box_on_ramp_sliding_acceleration.md)
- **Related:** [Ground support](../ground_support/ground_support.md)
- **Situations:** [Box on a ramp: At rest](../../../../objects/box_on_ramp/situations/box_on_ramp_at_rest.md), [Box on a ramp: Sliding down](../../../../objects/box_on_ramp/situations/box_on_ramp_sliding_down.md)
- **Objects:** [Box on a ramp](../../../../objects/box_on_ramp/box_on_ramp.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-6-common-forces>: Normal force on an object on a slope
<!-- END GENERATED: links -->
