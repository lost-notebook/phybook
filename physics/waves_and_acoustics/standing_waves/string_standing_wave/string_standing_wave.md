---
tags: [rule, derived]
---

# Standing waves on a string

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
f_n = n * v / (2 * L)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_n` | frequency of harmonic n | `Hz` |
| `n` | harmonic number: 1, 2, 3, ... | none |
| `v` | wave speed on the string | `m/s` |
| `L` | length between the fixed ends | `m` |

- **Conditions:** `n >= 1`; `n is a whole number`; `v > 0`; `L > 0`
- **Assumes:** both ends are fixed; ideal string
- **Doesn't apply to:** ends that aren't fixed
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A string with fixed ends can only vibrate steadily in patterns where a whole number of **half wavelengths** fits along it. The lowest frequency, where `n = 1`, sets the note you usually hear.

## Worked example

A 0.65 m string has a wave speed of 286 m/s (made-up values). Its lowest frequency is `1 × 286 / (2 × 0.65) = 220 Hz`.

## When it works

Use a whole number for `n`. On a real string, stiffness makes the higher frequencies slightly higher than this.

## Common mistakes

- Using a value of `n` that isn't a whole number.
- Using the speed of sound in air instead of the wave speed on the string.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Standing waves](../standing_waves.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md), [Acoustics](../../../../fields/field_acoustics.md)
- **Builds on:** [Wave speed, frequency and wavelength](../../wave_motion/wave_speed/wave_speed.md)
- **Used in results:** [Guitar string: lowest frequency](../../../../objects/guitar_string/results/guitar_string_frequency/guitar_string_frequency.md)
- **Related:** [Particle in an infinite box](../../../quantum_mechanics/quantum_systems/particle_in_box/particle_in_box.md), [Air column closed at one end](../closed_pipe_frequency/closed_pipe_frequency.md), [Air column open at both ends](../open_pipe_frequency/open_pipe_frequency.md)
- **Situations:** [Guitar string: After being plucked](../../../../objects/guitar_string/situations/guitar_string_plucked.md)
- **Objects:** [Guitar string](../../../../objects/guitar_string/guitar_string.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/16-6-standing-waves-and-resonance>: Standing waves on a string fixed at both ends
<!-- END GENERATED: links -->
