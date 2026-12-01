---
tags: [rule, derived]
---

# Projectile motion without air drag

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
x = x_0 + v_x * t
y = y_0 + v_y * t - g * t**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x` | horizontal position | `m` |
| `x_0` | starting horizontal position | `m` |
| `v_x` | starting horizontal velocity | `m/s` |
| `y` | height | `m` |
| `y_0` | starting height | `m` |
| `v_y` | starting vertical velocity, with up as positive | `m/s` |
| `g` | strength of gravity | `m/s^2` |
| `t` | time since launch | `s` |

- **Conditions:** `g > 0`; `t >= 0`
- **Assumes:** no air drag; constant gravity pointing straight down; flat Earth that isn't rotating
- **Doesn't apply to:** flights where air drag matters; after landing
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Without air drag, a thrown object keeps the same horizontal velocity, while gravity changes its vertical velocity. You can work out the two directions separately.

## Worked example

A ball is thrown from the ground at 10 m/s horizontally and 15 m/s upward. After 1.0 s, with `g = 9.81 m/s²`, it has moved 10 m horizontally and its height is `15 − 9.81 / 2 ≈ 10.1 m` (made-up values).

## When it works

Use it for short flights of slow, heavy, compact objects. Air drag can matter a lot for light or fast objects. It only applies between launch and landing.

## Common mistakes

- Thinking velocity is zero at the top. Only its vertical part is zero there.
- Using it after the object lands.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Builds on:** [Position with constant acceleration](../constant_acceleration_position/constant_acceleration_position.md)
- **Used to derive:** [Projectile range on level ground](../projectile_range/projectile_range.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../../../objects/ball/situations/ball_thrown.md), [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md), [Football](../../../../objects/football/football.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/4-3-projectile-motion>: Separate horizontal and vertical motion of a projectile
<!-- END GENERATED: links -->
