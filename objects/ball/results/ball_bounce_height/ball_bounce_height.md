---
tags: [result, derived]
---

# Ball: bounce height without air drag

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
h_2 = e**2 * h_1
```

| Symbol | Meaning | Unit |
|---|---|---|
| `h_2` | height reached after the bounce | `m` |
| `e` | coefficient of restitution between the ball and floor | none |
| `h_1` | height it was dropped from | `m` |

- **Conditions:** `h_1 > 0`; `e >= 0`; `e <= 1`
- **Assumes:** dropped from rest, straight down; no air drag or spin; the floor doesn't move; e is correct for this impact speed
- **Doesn't apply to:** significant air drag; spinning balls
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Each bounce reaches `e²` times the height of the drop. The speed after the bounce is `e` times the speed before, and bounce height depends on that speed **squared**.

## Worked example

A ball with `e = 0.80` is dropped from 1.0 m (made-up values). It bounces to `0.80² × 1.0 = 0.64 m`.

## When it works

Measure both heights to the same point on the ball, such as its lowest point. Use it for a straight drop with little air drag. `e` can change with impact speed, so later bounces may not follow exactly the same pattern.

## Common mistakes

- Forgetting to square `e`.
- Measuring one height to the ball's centre and the other to its lowest point.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Ball](../../ball.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Velocity and position with constant acceleration](../../../../physics/classical_mechanics/motion/constant_acceleration_speed/constant_acceleration_speed.md), [Coefficient of restitution](../../../../physics/classical_mechanics/momentum/coefficient_of_restitution/coefficient_of_restitution.md), [Ball: maximum height without air drag](../ball_maximum_height/ball_maximum_height.md)
- **Situations:** [Ball: Bouncing on a floor, with air drag ignored](../../situations/ball_bouncing.md)

## Sources

- <https://ocw.mit.edu/courses/8-01sc-classical-mechanics-fall-2016/mit8_01scs22_chapter15.pdf>: Section 15.3, equation 15.3.1: the coefficient of restitution
- <https://openstax.org/books/university-physics-volume-1/pages/3-5-free-fall>: Speed and height when an object falls freely
<!-- END GENERATED: links -->
