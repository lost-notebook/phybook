---
tags: [rule, derived]
---

# Wave speed, frequency and wavelength

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v = f * lam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | wave speed | `m/s` |
| `f` | frequency | `Hz` |
| `lam` | wavelength | `m` |

- **Conditions:** `f > 0`; `lam > 0`
- **Assumes:** steady wave with one frequency; constant wave speed
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A wave moves one wavelength in each cycle. **The source usually sets the frequency, and the material sets the speed.** Together they set the wavelength.

## Worked example

A 440 Hz sound travels at 343 m/s (made-up values). Its wavelength is `343 / 440 ≈ 0.78 m`.

## When it works

Use it for a wave with one frequency. When the wave enters a still material, its frequency stays the same, but its speed and wavelength can change.

## Common mistakes

- Thinking a higher frequency always makes a wave travel faster.
- Assuming the wavelength stays the same when the wave enters another material.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Wave motion](../wave_motion.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md), [Acoustics](../../../../fields/field_acoustics.md), [Optics](../../../../fields/field_optics.md)
- **Builds on:** [Average velocity](../../../classical_mechanics/motion/average_velocity/average_velocity.md)
- **Used to derive:** [Hydrogen spectral lines](../../../atomic_and_molecular_physics/spectra/hydrogen_spectrum/hydrogen_spectrum.md), [Approximate LED wavelength](../../../optics/light_sources_and_detectors/led_wavelength/led_wavelength.md), [Photodiode response](../../../optics/light_sources_and_detectors/photodiode_response/photodiode_response.md), [Doppler effect for sound](../../doppler_effect/doppler_shift/doppler_shift.md), [Air column closed at one end](../../standing_waves/closed_pipe_frequency/closed_pipe_frequency.md), [Air column open at both ends](../../standing_waves/open_pipe_frequency/open_pipe_frequency.md), [Standing waves on a string](../../standing_waves/string_standing_wave/string_standing_wave.md)
- **Used in results:** [Solar cell: longest useful wavelength](../../../../objects/solar_cell/results/solar_cell_longest_wavelength/solar_cell_longest_wavelength.md)
- **Related:** [Speed of P waves (seismic pressure waves)](../../../earth_and_environmental_physics/seismology/p_wave_speed/p_wave_speed.md), [Speed of S waves (seismic shear waves)](../../../earth_and_environmental_physics/seismology/s_wave_speed/s_wave_speed.md), [Phase velocity](../phase_velocity/phase_velocity.md)
- **Situations:** [Guitar string: After being plucked](../../../../objects/guitar_string/situations/guitar_string_plucked.md), [Silicon solar cell: In sunlight](../../../../objects/solar_cell/situations/solar_cell_in_sunlight.md)
- **Objects:** [Guitar string](../../../../objects/guitar_string/guitar_string.md), [Silicon solar cell](../../../../objects/solar_cell/solar_cell.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/16-1-traveling-waves>: Wave speed, wavelength and frequency
<!-- END GENERATED: links -->
