---
tags: [rule, definition]
---

# Sound intensity

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
I = P / A
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | sound intensity | `W/m^2` |
| `P` | sound power passing through the area | `W` |
| `A` | area at right angles to the sound's direction | `m^2` |

- **Conditions:** `A > 0`
- **Assumes:** same intensity over the area, or an average
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Sound intensity is how much sound power passes through each square metre.

## Worked example

0.010 W of sound passes evenly through 2.0 m² (made-up values). Its intensity is `0.010 / 2.0 = 0.0050 W/m²`.

## When it works

Use the area at right angles to the sound's direction.

## Common mistakes

- Using a speaker's electrical power as its sound power.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Sound](../sound.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md)
- **Used to derive:** [Sound spreading with distance](../spherical_spreading/spherical_spreading.md)
- **Related:** [Sound intensity level](../sound_level/sound_level.md)
- **Situations:** [Loudspeaker: Playing in an open space](../../../../objects/loudspeaker/situations/loudspeaker_open_space.md)
- **Objects:** [Loudspeaker](../../../../objects/loudspeaker/loudspeaker.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/17-3-sound-intensity>: Sound intensity as power divided by area
<!-- END GENERATED: links -->
