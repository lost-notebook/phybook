---
tags: [rule, derived]
---

# Hydrogen energy levels (Bohr model)

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E_n = -m_e * k**2 * e**4 / (2 * n**2 * hbar**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_n` | energy of level n, compared with a free electron and proton at rest | `J` |
| `m_e` | electron mass | `kg` |
| `k` | Coulomb constant | `N*m^2/C^2` |
| `e` | size of an electron's charge | `C` |
| `n` | level number: 1, 2, 3, ... | none |
| `hbar` | reduced Planck constant | `J*s` |

- **Conditions:** `m_e > 0`; `k > 0`; `e > 0`; `n is a whole number from 1`; `hbar > 0`
- **Assumes:** one electron and a much heavier proton; Bohr model; fine details and relativity are ignored
- **Doesn't apply to:** atoms with several electrons; very accurate energy levels
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The Bohr model gives hydrogen's main energy levels. Lean combines circular motion with Coulomb's law, `m_e v r = nħ`, and total energy. Quantum mechanics gives the same simple energies, but **electrons don't follow these circular paths**.

## Worked example

For `n = 1`, the energy is about −2.18 × 10⁻¹⁸ J, or −13.6 eV. For `n = 2`, it's `−13.6 / 2² = −3.4` eV.

## When it works

Use it for hydrogen's main levels. Accurate values also need the proton's motion and smaller effects. Atoms with several electrons need other models.

## Common mistakes

- Thinking an electron follows a circular path.
- Using it without changes for atoms with several electrons.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Hydrogen atom](../hydrogen_atom.md)
- **Also in:** [Quantum mechanics](../../../quantum_mechanics/quantum_mechanics.md)
- **Fields:** [Atomic and Molecular Physics](../../../../fields/field_atomic_and_molecular_physics.md), [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Builds on:** [Coulomb's law](../../../electromagnetism/electrostatics/coulombs_law/coulombs_law.md), [Centripetal force](../../../classical_mechanics/dynamics/centripetal_force/centripetal_force.md), [Kinetic energy](../../../classical_mechanics/energy/kinetic_energy/kinetic_energy.md)
- **Related:** [Hydrogen spectral lines](../../spectra/hydrogen_spectrum/hydrogen_spectrum.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/6-4-bohrs-model-of-the-hydrogen-atom>: Bohr's model and hydrogen energies
<!-- END GENERATED: links -->
