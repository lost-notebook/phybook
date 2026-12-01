---
tags: [rule, derived]
---

# Air column open at both ends

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
f_n = n * c / (2 * L)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_n` | resonant frequency | `Hz` |
| `n` | harmonic number: 1, 2, 3, ... | none |
| `c` | speed of sound in the tube | `m/s` |
| `L` | effective length of the air column | `m` |

- **Conditions:** `n >= 1`; `n is a whole number`; `c > 0`; `L > 0`
- **Assumes:** narrow tube; small sound waves; both ends open
- **Doesn't apply to:** wide tubes
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Both open ends must have the greatest air movement, so a whole number of **half wavelengths** fits inside. At these frequencies, the air column resonates, as in many wind instruments.

## Worked example

A 0.50 m tube is open at both ends, and sound travels at 343 m/s (made-up values). Its lowest frequency is `1 × 343 / (2 × 0.50) = 343 Hz`.

## When it works

`n` can be any whole number from 1. Air just outside an open end moves too, so the effective length is slightly more than the tube's length.

## Common mistakes

- Ignoring the extra length at an open end when you need an accurate answer.
- Using the formula for the other kind of tube.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Standing waves](../standing_waves.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md)
- **Builds on:** [Wave speed, frequency and wavelength](../../wave_motion/wave_speed/wave_speed.md)
- **Related:** [Standing waves on a string](../string_standing_wave/string_standing_wave.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/17-4-normal-modes-of-a-standing-sound-wave>: Resonance in tubes with open and closed ends
<!-- END GENERATED: links -->
