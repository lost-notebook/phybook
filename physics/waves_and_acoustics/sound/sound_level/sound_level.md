---
tags: [rule, definition]
---

# Sound intensity level

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
beta = 10 * log10(I / I_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `beta` | sound intensity level | `dB` |
| `I` | sound intensity | `W/m^2` |
| `I_0` | reference intensity, 10⁻¹² W/m² in air | `W/m^2` |

- **Conditions:** `I > 0`; `I_0 > 0`
- **Assumes:** the same reference intensity is used throughout
- **Doesn't apply to:** deciding whether a sound is safe
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Decibels use a logarithmic scale. Each extra 10 dB means **ten times** the intensity. In air, the usual reference intensity is `10⁻¹² W/m²`. Here, `log10` means the base-10 logarithm.

## Worked example

A sound has an intensity of 10⁻⁶ W/m², which is 10⁶ times the reference (made-up value). Its level is `10 × 6 = 60` dB.

## When it works

Water uses a different reference, so you can't directly compare decibel values in air and water. Loudness also depends on pitch and the listener. **Loud sounds can damage hearing**, and this formula doesn't give safe limits.

## Common mistakes

- Adding decibel levels directly. Add the intensities first, when the sounds don't form a steady pattern together.
- Thinking 60 dB has twice the intensity of 30 dB. It has 1000 times the intensity.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Sound](../sound.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md)
- **Used in results:** [Loudspeaker: level change with distance](../../../../objects/loudspeaker/results/loudspeaker_level_change/loudspeaker_level_change.md)
- **Related:** [Sound intensity](../sound_intensity/sound_intensity.md), [Power loss in an optical fibre](../../../optics/optical_fibres/fibre_loss/fibre_loss.md), [Sabine's reverberation formula](../sabine_reverberation/sabine_reverberation.md)
- **Situations:** [Loudspeaker: Playing in an open space](../../../../objects/loudspeaker/situations/loudspeaker_open_space.md)
- **Objects:** [Loudspeaker](../../../../objects/loudspeaker/loudspeaker.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/17-3-sound-intensity>: Sound intensity level in decibels
<!-- END GENERATED: links -->
