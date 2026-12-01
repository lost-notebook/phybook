---
tags: [result, derived]
---

# Solar cell: longest useful wavelength

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
lam_max = h * c_0 / E_g
```

| Symbol | Meaning | Unit |
|---|---|---|
| `lam_max` | longest wavelength in empty space that can be absorbed this way | `m` |
| `h` | Planck constant | `J*s` |
| `c_0` | speed of light in empty space | `m/s` |
| `E_g` | band gap | `J` |

- **Conditions:** `h > 0`; `c_0 > 0`; `E_g > 0`
- **Assumes:** one photon creates one electron and one hole; photon energy equals the band gap; lattice vibrations don't add energy
- **Doesn't apply to:** working out efficiency
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Light with a longer wavelength than this usually doesn't have enough energy in each photon for the cell to use.

## Worked example

Silicon's band gap is about 1.12 eV, or `1.79 × 10⁻¹⁹ J`. So `λ_max = 6.626 × 10⁻³⁴ × 2.998 × 10⁸ / (1.79 × 10⁻¹⁹) ≈ 1.11 × 10⁻⁶ m`, which is infrared light.

## When it works

Use the band gap at the cell's temperature. Silicon also needs help from vibrations between its atoms to absorb light near this limit. The limit isn't perfectly sharp, so absorption near it is weak.

## Common mistakes

- Thinking every shorter wavelength is used equally well.
- Using the band gap in electronvolts without converting it to joules.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Silicon solar cell](../../solar_cell.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Photonics](../../../../fields/field_photonics.md)
- **Builds on:** [Photon energy](../../../../physics/quantum_mechanics/quantum_states/photon_energy/photon_energy.md), [Wave speed, frequency and wavelength](../../../../physics/waves_and_acoustics/wave_motion/wave_speed/wave_speed.md)
- **Situations:** [Silicon solar cell: In sunlight](../../situations/solar_cell_in_sunlight.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/6-2-photoelectric-effect>: Photon energy
- <https://openstax.org/books/university-physics-volume-3/pages/9-5-band-theory-of-solids>: Band gaps
<!-- END GENERATED: links -->
