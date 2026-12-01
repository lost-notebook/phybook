---
tags: [rule, definition]
---

# Phase velocity

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
v_p = omega / k
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_p` | phase velocity | `m/s` |
| `omega` | angular frequency | `rad/s` |
| `k` | wave number, 2π divided by the wavelength | `rad/m` |

- **Conditions:** `k != 0`
- **Assumes:** steady wave with one frequency
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Phase velocity is how fast one point in a wave's pattern, such as a peak, moves.

## Worked example

A wave has `ω = 600 rad/s` and `k = 2.0 rad/m` (made-up values). Its phase velocity is `600 / 2.0 = 300 m/s`.

## When it works

Use it for a wave with one frequency. Signals and groups of waves can travel at a different speed.

## Common mistakes

- Thinking phase velocity always shows how fast energy or information travels.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Wave motion](../wave_motion.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md), [Optics](../../../../fields/field_optics.md)
- **Related:** [Wave speed, frequency and wavelength](../wave_speed/wave_speed.md), [Refractive index](../../../optics/refraction/refractive_index/refractive_index.md), [Group velocity](../group_velocity/group_velocity.md)

## Sources

- <https://web.mit.edu/2.016/www/handouts/2005Reading7.pdf>: Phase velocity of water waves
<!-- END GENERATED: links -->
