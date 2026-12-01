---
tags: [rule, derived]
---

# Sound spreading with distance

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
I = P / (4 * pi * r**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | intensity | `W/m^2` |
| `P` | total power sent out | `W` |
| `r` | distance from the source | `m` |

- **Conditions:** `P >= 0`; `r > 0`
- **Assumes:** small source that sends power equally in all directions; nothing is absorbed or reflected
- **Doesn't apply to:** echoing rooms, if reflections matter; close to large sources
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Sound spreads over a larger and larger sphere. Doubling the distance makes the intensity **four times weaker**. The same formula works for light or radiation under the same conditions.

## Worked example

A small source sends out 0.10 W of sound. At 2.0 m, its intensity is `0.10 / (4π × 2.0²) ≈ 0.0020 W/m²` (made-up values).

## When it works

Use it outdoors, away from surfaces, for sound sent out equally in all directions. Indoors, reflections can make distant sound much louder. Close to a large speaker, use another model.

## Common mistakes

- Using it in an echoing room without including reflections.
- Using the electrical power of a speaker.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Sound](../sound.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md), [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Builds on:** [Sound intensity](../sound_intensity/sound_intensity.md)
- **Used in results:** [Loudspeaker: level change with distance](../../../../objects/loudspeaker/results/loudspeaker_level_change/loudspeaker_level_change.md)
- **Related:** [Radiation passing through a material](../../../nuclear_physics/radiation_and_matter/radiation_attenuation/radiation_attenuation.md)
- **Situations:** [Loudspeaker: Playing in an open space](../../../../objects/loudspeaker/situations/loudspeaker_open_space.md)
- **Objects:** [Loudspeaker](../../../../objects/loudspeaker/loudspeaker.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/17-3-sound-intensity>: Intensity around a source that spreads equally in all directions
<!-- END GENERATED: links -->
