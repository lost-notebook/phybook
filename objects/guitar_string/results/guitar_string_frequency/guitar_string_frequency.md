---
tags: [result, derived]
---

# Guitar string: lowest frequency

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
f_1 = sqrt(F_T / mu) / (2 * L)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_1` | lowest frequency | `Hz` |
| `F_T` | tension | `N` |
| `mu` | mass of each metre of string | `kg/m` |
| `L` | vibrating length | `m` |

- **Conditions:** `F_T > 0`; `mu > 0`; `L > 0`
- **Assumes:** ideal string fixed at both ends; small vibrations
- **Doesn't apply to:** very stiff or thick strings
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the note from a string's tension, mass per metre and length. Four times the tension **doubles** the frequency. Halving the length doubles it too.

## Worked example

A 0.65 m string has 80 N of tension and a mass of 0.00098 kg for each metre. Its lowest frequency is `√(80 / 0.00098) / (2 × 0.65) ≈ 220 Hz` (made-up values).

## When it works

Use the length that is free to vibrate. Pressing a string against a fret also increases its tension slightly, which raises the note.

## Common mistakes

- Using the string's total length, including the part past the bridge.
- Overtightening a real string. It can break.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Guitar string](../../guitar_string.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md), [Acoustics](../../../../fields/field_acoustics.md)
- **Builds on:** [Wave speed on a string](../../../../physics/waves_and_acoustics/wave_motion/string_wave_speed/string_wave_speed.md), [Standing waves on a string](../../../../physics/waves_and_acoustics/standing_waves/string_standing_wave/string_standing_wave.md)
- **Situations:** [Guitar string: After being plucked](../../situations/guitar_string_plucked.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/16-6-standing-waves-and-resonance>: Standing waves on a string fixed at both ends
- <https://openstax.org/books/university-physics-volume-1/pages/16-3-wave-speed-on-a-stretched-string>: Wave speed on a string
<!-- END GENERATED: links -->
