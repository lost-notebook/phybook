---
tags: [rule, definition]
---

# Refractive index

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
n = c_0 / v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `n` | refractive index | none |
| `c_0` | speed of light in empty space | `m/s` |
| `v` | phase speed of light in the material | `m/s` |

- **Conditions:** `c_0 > 0`; `v > 0`
- **Assumes:** one frequency of light
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Refractive index compares light's speed in empty space with its phase speed in a material.

## Worked example

Light travels at `2.0 × 10⁸ m/s` in a type of glass (made-up value). Its index is `3.0 × 10⁸ / (2.0 × 10⁸) = 1.5`.

## When it works

The index changes slightly with colour, which is why prisms spread light into a rainbow. It isn't always above 1, such as for some X-rays. That doesn't let information travel faster than light in empty space.

## Common mistakes

- Using one index for every colour when accuracy matters.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Refraction](../refraction.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Related:** [Phase velocity](../../../waves_and_acoustics/wave_motion/phase_velocity/phase_velocity.md), [Speed of electromagnetic waves](../../../electromagnetism/electromagnetic_waves/electromagnetic_wave_speed/electromagnetic_wave_speed.md), [Snell's law](../snells_law/snells_law.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/1-3-refraction>: Refractive index and the speed of light in materials
<!-- END GENERATED: links -->
