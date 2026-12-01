---
tags: [rule, derived]
---

# Fermi energy of free electrons

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E_F = hbar**2 * (3 * pi**2 * n)**(2/3) / (2 * m_e)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_F` | Fermi energy, measured from the lowest state | `J` |
| `hbar` | reduced Planck constant | `J*s` |
| `n` | free electrons in each cubic metre | `1/m^3` |
| `m_e` | electron mass | `kg` |

- **Conditions:** `hbar > 0`; `n > 0`; `m_e > 0`
- **Assumes:** free electrons at absolute zero; three-dimensional material; two spin states; speeds much lower than the speed of light
- **Doesn't apply to:** ordinary undoped semiconductors
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

No two electrons can be in exactly the same state. They fill the states from the bottom up, and the Fermi energy is the **highest filled energy** at absolute zero. Counting the states gives `n = k_F³/(3π²)`. Lean combines this with `E_F = ħ²k_F²/(2m_e)`.

## Worked example

Copper has about `8.5 × 10²⁸` free electrons per m³. With `ħ = 1.055 × 10⁻³⁴ J·s` and `m_e = 9.11 × 10⁻³¹ kg`, this gives about 1.1 × 10⁻¹⁸ J, or 7.0 eV.

## When it works

It's a good starting point for simple metals. The atoms in real crystals change the energy levels.

## Common mistakes

- Thinking every electron has this energy. It's the highest filled level.
- Using it for an ordinary undoped semiconductor.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electron bands](../electron_bands.md)
- **Also in:** [Quantum mechanics](../../../quantum_mechanics/quantum_mechanics.md), [Statistical mechanics](../../../statistical_mechanics/statistical_mechanics.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md)
- **Related:** [Chandrasekhar white-dwarf mass limit](../../../astrophysics_and_cosmology/compact_objects/chandrasekhar_limit/chandrasekhar_limit.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-4-free-electron-model-of-metals>: Fermi energy in the free-electron model
<!-- END GENERATED: links -->
