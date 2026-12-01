---
tags: [rule, law]
---

# Lorentz transformation

<!-- BEGIN GENERATED: facts -->
**Law**

```text
x = gam * (x_p + v * t_p)
t = gam * (t_p + v * x_p / c_0**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x` | position in frame S | `m` |
| `gam` | Lorentz factor | none |
| `x_p` | position in moving frame S' | `m` |
| `v` | velocity of S' relative to S | `m/s` |
| `t_p` | time in moving frame S' | `s` |
| `t` | time in frame S | `s` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `gam >= 1`; `c_0 > 0`; `abs(v) < c_0`
- **Assumes:** frames move at constant velocity along x; their starting points and times match; gravity can be ignored
- **Doesn't apply to:** strong gravity
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This converts positions **and times** between moving frames. Two events at the same time in one frame may happen at different times in another.

## Worked example

At `v = 0.60c_0`, with `x′ = 0` and `t′ = 10 s`, `t = 1.25 × 10 = 12.5 s` (made-up time).

## When it works

Positions at right angles to the motion stay the same. Use small or constant-velocity frames with negligible gravity.

## Common mistakes

- Assuming everyone agrees on which distant events happen at the same time.
- Mixing up the direction of `v`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Spacetime](../spacetime.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md)
- **Used to derive:** [Relativistic velocity addition](../relativistic_velocity_addition/relativistic_velocity_addition.md), [Spacetime interval](../spacetime_interval/spacetime_interval.md)
- **Related:** [Lorentz factor](../lorentz_factor/lorentz_factor.md), [Relative velocity](../../../classical_mechanics/motion/relative_velocity/relative_velocity.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-5-the-lorentz-transformation>: Lorentz transformation
<!-- END GENERATED: links -->
