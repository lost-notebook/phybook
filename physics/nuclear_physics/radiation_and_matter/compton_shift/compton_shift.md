---
tags: [rule, derived]
---

# Compton scattering

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
lam_2 - lam_1 = h * (1 - cos(theta)) / (m_e * c_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `lam_2` | photon wavelength after scattering | `m` |
| `lam_1` | photon wavelength before scattering | `m` |
| `h` | Planck constant | `J*s` |
| `theta` | angle between the photon's old and new directions | `rad` |
| `m_e` | electron mass | `kg` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `lam_1 > 0`; `h > 0`; `m_e > 0`; `c_0 > 0`
- **Assumes:** electron is free and starts at rest
- **Doesn't apply to:** tightly held electrons; finding how likely scattering is
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A photon that scatters from an electron gives it some energy, so the photon's wavelength gets longer. Lean uses conservation of relativistic energy and momentum, with photon momentum `h/λ`.

## Worked example

At 90°, the wavelength increases by `6.626 × 10⁻³⁴ / (9.109 × 10⁻³¹ × 2.998 × 10⁸) ≈ 2.43 × 10⁻¹² m`.

## When it works

It works when the photon's energy is much greater than the energy holding the electron in its atom. It gives the wavelength change, not how likely the photon is to scatter at each angle.

## Common mistakes

- Using it when the electron is tightly held.
- Thinking the wavelength change depends on the starting wavelength. At a given angle, it doesn't.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Radiation and matter](../radiation_and_matter.md)
- **Also in:** [Quantum mechanics](../../../quantum_mechanics/quantum_mechanics.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Related:** [Photon energy](../../../quantum_mechanics/quantum_states/photon_energy/photon_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/6-3-the-compton-effect>: The Compton shift and how it is worked out
<!-- END GENERATED: links -->
