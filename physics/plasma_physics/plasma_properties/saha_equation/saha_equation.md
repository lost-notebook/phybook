---
tags: [rule, law]
---

# Saha equation

<!-- BEGIN GENERATED: facts -->
**Law**

```text
n_e * n_i / n_n = 2 * (Z_i / Z_n) * (2 * pi * m_e * k_B * T / h**2)**(3/2) * exp(-E_i / (k_B * T))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `n_e` | electrons in each cubic metre | `1/m^3` |
| `n_i` | singly charged ions in each cubic metre | `1/m^3` |
| `n_n` | neutral atoms in each cubic metre | `1/m^3` |
| `Z_i` | ion's internal partition function | none |
| `Z_n` | neutral atom's internal partition function | none |
| `m_e` | electron mass | `kg` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |
| `h` | Planck constant | `J*s` |
| `E_i` | energy needed to remove one electron | `J` |

- **Conditions:** `n_n > 0`; `Z_i > 0`; `Z_n > 0`; `m_e > 0`; `k_B > 0`; `T > 0`; `h > 0`
- **Assumes:** thermal equilibrium with one temperature; gas is thin enough for the particles to act like ideal gases; first electron removed from neutral atoms; partition functions start from each particle's lowest energy
- **Doesn't apply to:** plasma out of thermal equilibrium; dense plasmas
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This links the numbers of neutral atoms, ions and free electrons in hot gas. Higher temperatures usually create more ions, while higher density makes it easier for ions and electrons to recombine. The partition functions count available internal energy states. For the electron, the 2 counts its two spin states.

## Worked example

For neutral hydrogen becoming a proton, `2 Z_i/Z_n` is about 1 at moderate temperatures when only the lowest atomic level matters. The proton's spin cancels if you treat it the same way for both particles.

## When it works

It doesn't work in many ordinary glowing tubes, because electrons can be much hotter than the gas. Dense plasmas and multiply charged ions need more terms.

## Common mistakes

- Using it when electrons and gas have different temperatures.
- Forgetting the electron's two spin states.
- Mixing electronvolts and joules.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Plasma properties](../plasma_properties.md)
- **Also in:** [Statistical mechanics](../../../statistical_mechanics/statistical_mechanics.md), [Astrophysics and cosmology](../../../astrophysics_and_cosmology/astrophysics_and_cosmology.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md)

## Sources

- <https://ocw.mit.edu/courses/16-55-ionized-gases-fall-2014/68877305117df1af0c7b0bffbc5392e5_MIT16_55F14_Lecture22.pdf>: Saha equation for ionisation in equilibrium
<!-- END GENERATED: links -->
