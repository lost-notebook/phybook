---
tags: [rule, law]
---

# Adding waves

<!-- BEGIN GENERATED: facts -->
**Law**

```text
y = y_1 + y_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `y` | total displacement | `m` |
| `y_1` | displacement from wave 1 | `m` |
| `y_2` | displacement from wave 2 | `m` |

- **Assumes:** both waves act at the same place and time, in the same direction; small enough waves for their effects to simply add
- **Doesn't apply to:** shock waves and other very strong waves
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When waves overlap, add their displacements, including signs. They can make a bigger wave or cancel out, then carry on unchanged.

## Worked example

One wave lifts a point by 2.0 cm while another lowers it by 1.5 cm (made-up values). The total is `2.0 − 1.5 = 0.5` cm.

## When it works

Use it for small waves. Very strong waves, such as shock waves, can change each other. For movement in different directions, add them as vectors.

## Common mistakes

- Adding intensities instead of displacements when waves keep a steady pattern together.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Interference](../wave_interference.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md), [Acoustics](../../../../fields/field_acoustics.md), [Optics](../../../../fields/field_optics.md)
- **Used to derive:** [Interference of two equal waves](../two_wave_interference/two_wave_interference.md)
- **Related:** [Bright lines from a double slit](../../../optics/optical_interference/double_slit_maxima/double_slit_maxima.md), [Beats](../beat_frequency/beat_frequency.md)
- **Situations:** [Guitar string: After being plucked](../../../../objects/guitar_string/situations/guitar_string_plucked.md)
- **Objects:** [Guitar string](../../../../objects/guitar_string/guitar_string.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/16-5-interference-of-waves>: The principle of superposition
<!-- END GENERATED: links -->
