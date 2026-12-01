---
tags: [rule, derived]
---

# Density of a cubic crystal

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
rho = n * M / (N_A * a**3)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `rho` | density | `kg/m^3` |
| `n` | atoms in each repeating cube | none |
| `M` | mass of one mole of atoms | `kg/mol` |
| `N_A` | Avogadro constant | `1/mol` |
| `a` | side length of the repeating cube | `m` |

- **Conditions:** `n > 0`; `M > 0`; `N_A > 0`; `a > 0`
- **Assumes:** perfect cubic crystal of one element
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A crystal repeats the same tiny pattern over and over. Density is the mass of the atoms in one repeating cube divided by its volume.

## Worked example

Copper has 4 atoms in each cube, `M = 0.0635 kg/mol` and `a = 3.61 × 10⁻¹⁰ m`. Its density is `4 × 0.0635 / (6.022 × 10²³ × (3.61 × 10⁻¹⁰)³) ≈ 8970 kg/m³`.

## When it works

Count only the part of each atom that's inside the cube. Missing atoms and other faults can slightly lower the density of a real crystal.

## Common mistakes

- Counting a corner atom as a whole atom. Only one eighth of it is in each cube.
- Using the molar mass in g/mol.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Crystals](../crystals.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md)
- **Builds on:** [Density](../../../fluid_dynamics/pressure/mass_density/mass_density.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-3-bonding-in-crystalline-solids>: Crystal structure and unit cells
<!-- END GENERATED: links -->
