---
tags: [rule, derived]
---

# Projectile range on level ground

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
R = v_0**2 * sin(2 * theta) / g
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R` | horizontal distance | `m` |
| `v_0` | launch speed | `m/s` |
| `theta` | launch angle above horizontal | `rad` |
| `g` | strength of gravity | `m/s^2` |

- **Conditions:** `v_0 > 0`; `g > 0`; `theta > 0`; `theta < pi/2`
- **Assumes:** no air drag; constant gravity; lands at its launch height
- **Doesn't apply to:** landing at a different height; flights where air drag matters
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is how far a thrown object travels before returning to its launch height. Without air drag, a launch angle of 45° gives the greatest range.

## Worked example

A ball is launched at 20 m/s and 45°, where `g = 9.81 m/s²` (made-up values). Its range is `20² × sin(90°) / 9.81 ≈ 41 m`.

## When it works

Use it only when the object lands at its launch height and air drag is very small. Air drag usually makes the range shorter and lowers the best launch angle.

## Common mistakes

- Using it when the landing is higher or lower than the launch.
- Forgetting to double the angle.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md), [Ballistics](../../../../fields/field_ballistics.md)
- **Builds on:** [Projectile motion without air drag](../projectile_motion/projectile_motion.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../../../objects/ball/situations/ball_thrown.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/4-3-projectile-motion>: Range of a projectile that lands at its launch height
<!-- END GENERATED: links -->
