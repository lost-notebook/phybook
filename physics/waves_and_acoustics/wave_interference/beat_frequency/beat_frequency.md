---
tags: [rule, derived]
---

# Beats

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
f_b = abs(f_1 - f_2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_b` | number of beats each second | `Hz` |
| `f_1` | frequency of sound 1 | `Hz` |
| `f_2` | frequency of sound 2 | `Hz` |

- **Conditions:** `f_1 > 0`; `f_2 > 0`
- **Assumes:** two steady sounds with similar frequencies and equal amplitudes
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Two sounds with slightly different pitches get louder and quieter together. These changes are called **beats**. Adding the waves gives `2A cos(π(f₁ − f₂)t) sin(π(f₁ + f₂)t)`. The cosine controls the loudness at `|f₁ − f₂|/2` cycles each second. Each cycle is loud **twice**, which doubles the number of beats. Lean uses that cosine frequency.

## Worked example

A 440 Hz and a 443 Hz sound make `443 − 440 = 3` beats each second (made-up values). Musicians use this to tune instruments.

## When it works

It's easiest to hear when the frequencies are close. If they're far apart, you usually hear two sounds. If one is louder, the beats don't reach silence.

## Common mistakes

- Giving the beat frequency as half the difference.
- Thinking beats are an extra sound added to the other two.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Interference](../wave_interference.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md), [Acoustics](../../../../fields/field_acoustics.md)
- **Related:** [Adding waves](../wave_superposition/wave_superposition.md)
- **Situations:** [Guitar string: After being plucked](../../../../objects/guitar_string/situations/guitar_string_plucked.md)
- **Objects:** [Guitar string](../../../../objects/guitar_string/guitar_string.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/17-6-beats>: Beat frequency from two similar frequencies
<!-- END GENERATED: links -->
