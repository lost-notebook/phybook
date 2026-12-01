---
tags: [rule, derived]
---

# Doppler effect for sound

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
f_o = f_s * (c + v_o) / (c - v_s)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_o` | frequency heard by the observer | `Hz` |
| `f_s` | frequency made by the source | `Hz` |
| `c` | speed of sound | `m/s` |
| `v_o` | observer's speed toward the source, negative when moving away | `m/s` |
| `v_s` | source's speed toward the observer, negative when moving away | `m/s` |

- **Conditions:** `f_s > 0`; `c > 0`; `v_s < c`; `v_o > -c`
- **Assumes:** still air; movement along the line between the source and observer; source slower than sound; observer not moving away at or above the speed of sound
- **Doesn't apply to:** light; sources at or above the speed of sound; wind, unless speeds are measured relative to the air
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A moving source squeezes or stretches the waves around it. A moving observer meets the waves more or less often. Lean first finds the new wavelength, `(c − v_s)/f_s`, then the frequency the observer hears. **Moving toward each other raises the pitch.**

## Worked example

A 500 Hz siren moves at 30 m/s toward someone standing still, and sound travels at 343 m/s. They hear `500 × 343 / (343 − 30) ≈ 548 Hz` (made-up values).

## When it works

Measure both speeds relative to the air. If movement is at an angle, use only the part along the line between them when the sound is sent out or received. Light needs a different formula.

## Common mistakes

- Mixing up the signs.
- Thinking pitch keeps rising because the source gets closer. At a constant speed straight toward you, the pitch stays the same, but the sound gets louder.
- Using it for light.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Doppler effect](../doppler_effect.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md), [Wave Physics](../../../../fields/field_wave_physics.md)
- **Builds on:** [Wave speed, frequency and wavelength](../../wave_motion/wave_speed/wave_speed.md)
- **Related:** [Cosmological redshift](../../../astrophysics_and_cosmology/expansion_of_the_universe/cosmological_redshift/cosmological_redshift.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/17-7-the-doppler-effect>: How moving sources and observers change the frequency heard
<!-- END GENERATED: links -->
