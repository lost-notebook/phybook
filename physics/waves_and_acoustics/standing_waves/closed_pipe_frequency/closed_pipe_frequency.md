---
tags: [rule, derived]
---

# Air column closed at one end

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
f_n = n * c / (4 * L)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_n` | resonant frequency | `Hz` |
| `n` | harmonic number: 1, 3, 5, ... | none |
| `c` | speed of sound in the tube | `m/s` |
| `L` | effective length of the air column | `m` |

- **Conditions:** `n >= 1`; `n is an odd whole number`; `c > 0`; `L > 0`
- **Assumes:** narrow tube; small sound waves; one end open and one closed
- **Doesn't apply to:** wide tubes
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The closed end has no air movement, and the open end has the most. An **odd** number of quarter wavelengths fits inside. At these frequencies, the air column resonates, as in many wind instruments.

## Worked example

A 0.50 m tube is closed at one end, and sound travels at 343 m/s (made-up values). Its lowest frequency is `1 × 343 / (4 × 0.50) ≈ 172 Hz`.

## When it works

Use only **odd** values of `n`: 1, 3, 5 and so on. Air just outside an open end moves too, so the effective length is slightly more than the tube's length.

## Common mistakes

- Ignoring the extra length at an open end when you need an accurate answer.
- Using the formula for the other kind of tube.
- Using an even value of `n`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Standing waves](../standing_waves.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md)
- **Builds on:** [Wave speed, frequency and wavelength](../../wave_motion/wave_speed/wave_speed.md)
- **Related:** [Standing waves on a string](../string_standing_wave/string_standing_wave.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/17-4-normal-modes-of-a-standing-sound-wave>: Resonance in tubes with open and closed ends
<!-- END GENERATED: links -->
