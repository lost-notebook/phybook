---
tags: [result, derived]
---

# Ball: maximum height without air drag

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
h = v_y**2 / (2 * g)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `h` | highest point above the launch point | `m` |
| `v_y` | upward launch velocity | `m/s` |
| `g` | strength of gravity | `m/s^2` |

- **Conditions:** `g > 0`; `v_y >= 0`
- **Assumes:** no air drag; constant gravity; launched upward
- **Doesn't apply to:** flights where air drag matters
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives how high the ball rises above its launch point. Only its **upward** launch velocity matters, not its horizontal velocity.

## Worked example

A ball is thrown upward at 15 m/s, where `g = 9.81 m/s²` (made-up values). It rises `15² / (2 × 9.81) ≈ 11.5 m`.

## When it works

Use it when air drag is very small. It gives the height above the **launch point**, so add the launch point's height if you need the height above the ground.

## Common mistakes

- Using the total launch speed for a throw at an angle.
- Thinking the ball has no acceleration at the top.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Ball](../../ball.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Builds on:** [Velocity and position with constant acceleration](../../../../physics/classical_mechanics/motion/constant_acceleration_speed/constant_acceleration_speed.md)
- **Used in results:** [Ball: bounce height without air drag](../ball_bounce_height/ball_bounce_height.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../situations/ball_thrown.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/4-3-projectile-motion>: Vertical motion of a projectile and its maximum height
<!-- END GENERATED: links -->
