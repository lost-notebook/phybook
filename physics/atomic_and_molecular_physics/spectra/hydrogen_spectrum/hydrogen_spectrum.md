---
tags: [rule, derived]
---

# Hydrogen spectral lines

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
1 / lam = Ry * (1 / n_1**2 - 1 / n_2**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `lam` | wavelength in empty space | `m` |
| `Ry` | Rydberg constant for hydrogen | `1/m` |
| `n_1` | lower level | none |
| `n_2` | higher level | none |

- **Conditions:** `Ry > 0`; `n_1 and n_2 are whole numbers`; `n_2 > n_1`; `n_1 > 0`
- **Assumes:** main energy levels of hydrogen; one photon changes the energy between two levels; small recoil effects are ignored
- **Doesn't apply to:** atoms with several electrons; very accurate spectra
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When hydrogen drops to a lower energy level, it can give off a photon with the energy difference. Lean uses `E_n = −hc₀Ry/n²`, photon energy and wave speed. This creates **certain colours**, not a continuous rainbow.

## Worked example

With `Ry ≈ 1.097 × 10⁷` per metre, dropping from level 3 to 2 gives `1/λ = 1.097 × 10⁷ × (1 / 4 − 1 / 9) ≈ 1.52 × 10⁶` per metre, or about 656 nm, which is red.

## When it works

Higher accuracy needs the proton's motion and smaller energy shifts. Other atoms usually need different formulas.

## Common mistakes

- Using it without changes for every atom.
- Swapping the two levels.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Spectra](../spectra.md)
- **Fields:** [Atomic and Molecular Physics](../../../../fields/field_atomic_and_molecular_physics.md), [Optics](../../../../fields/field_optics.md)
- **Builds on:** [Photon energy](../../../quantum_mechanics/quantum_states/photon_energy/photon_energy.md), [Wave speed, frequency and wavelength](../../../waves_and_acoustics/wave_motion/wave_speed/wave_speed.md)
- **Related:** [Hydrogen energy levels (Bohr model)](../../hydrogen_atom/bohr_hydrogen_energy/bohr_hydrogen_energy.md), [Photon from an atomic energy change](../../transitions/transition_photon/transition_photon.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/6-4-bohrs-model-of-the-hydrogen-atom>: Hydrogen spectral lines
- <https://openstax.org/books/university-physics-volume-3/pages/8-5-atomic-spectra-and-x-rays>: Atomic transitions and spectra
<!-- END GENERATED: links -->
