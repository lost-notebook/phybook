---
tags: [rule, derived]
---

# Ground support

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
N = W - T
```

| Symbol | Meaning | Unit |
|---|---|---|
| `N` | upward push from the ground | `N` |
| `W` | size of the weight | `N` |
| `T` | upward thrust | `N` |

- **Conditions:** `W > 0`; `T >= 0`; `T <= W`
- **Assumes:** at rest on level ground; weight, thrust and ground support are the only vertical forces
- **Doesn't apply to:** take-off or flight; sloping ground; accelerating ground, such as a lift
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The ground pushes up just enough to support the part of the weight that thrust doesn't. With no thrust, the ground supports all of it. When thrust equals weight, the ground no longer needs to push up.

## Worked example

A unit weighs 11.8 N and has 5.0 N of thrust (made-up values). The ground pushes up with `11.8 − 5.0 = 6.8 N`, so the unit stays on the ground.

## When it works

Use it only while the object is at rest on level ground and `T ≤ W`. The ground can push but not pull, so `N` can't be negative. If `T > W`, the object starts to rise and this formula no longer applies.

## Common mistakes

- Using it after take-off.
- Assuming ground support always equals weight.
- Leaving out other vertical forces.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Forces](../forces.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Statics](../../../../fields/field_statics.md)
- **Builds on:** [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md)
- **Related:** [Weight](../weight/weight.md), [Push from the ground on a moving body](../../../biophysics/body_mechanics/ground_reaction_force/ground_reaction_force.md), [Normal force on a slope](../slope_normal_force/slope_normal_force.md)
- **Situations:** [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md)
- **Objects:** [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-6-common-forces>: Normal force, which equals weight when an object rests on a level surface with no other vertical force
- <https://openstax.org/books/university-physics-volume-1/pages/5-3-newtons-second-law>: Balancing the forces on an object that isn't accelerating
<!-- END GENERATED: links -->
