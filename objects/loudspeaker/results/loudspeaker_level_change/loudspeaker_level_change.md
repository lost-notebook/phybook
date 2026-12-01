---
tags: [result, derived]
---

# Loudspeaker: level change with distance

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d_beta = 20 * log10(r_1 / r_2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d_beta` | change in level when moving from r_1 to r_2 | `dB` |
| `r_1` | first distance | `m` |
| `r_2` | second distance | `m` |

- **Conditions:** `r_1 > 0`; `r_2 > 0`
- **Assumes:** small source that sends sound equally in all directions; no reflections or absorption; power stays the same
- **Doesn't apply to:** rooms with reflections; close to a large speaker
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Doubling the distance lowers the sound level by about **6 dB**. The speaker's power and the reference intensity cancel out.

## Worked example

Moving from 1.0 m to 2.0 m changes the level by 20 × log₁₀(0.50) ≈ −6.0 dB.

## When it works

Use it outdoors, away from reflections and not too close to the speaker. In a room, the level usually drops by less.

## Common mistakes

- Using 10 instead of 20. Intensity depends on distance squared.
- Using it in an echoing room.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Loudspeaker](../../loudspeaker.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md)
- **Builds on:** [Sound spreading with distance](../../../../physics/waves_and_acoustics/sound/spherical_spreading/spherical_spreading.md), [Sound intensity level](../../../../physics/waves_and_acoustics/sound/sound_level/sound_level.md)
- **Situations:** [Loudspeaker: Playing in an open space](../../situations/loudspeaker_open_space.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/17-3-sound-intensity>: Sound level and intensity spreading with distance
<!-- END GENERATED: links -->
