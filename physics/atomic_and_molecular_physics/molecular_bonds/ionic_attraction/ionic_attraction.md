---
tags: [rule, law]
---

# Attraction energy of two ions

<!-- BEGIN GENERATED: facts -->
**Law**

```text
U = -k * e**2 / r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `U` | attraction energy | `J` |
| `k` | Coulomb constant | `N*m^2/C^2` |
| `e` | size of an electron's charge | `C` |
| `r` | distance between the ions' centres | `m` |

- **Conditions:** `k > 0`; `e > 0`; `r > 0`
- **Assumes:** one ion has charge +e and the other −e; ions act like points; zero energy at infinite distance
- **Doesn't apply to:** a full bond energy; ions that overlap
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Opposite ions attract, which helps hold them together in an ionic bond. This is **only the attraction part**. At short distances, electrons repel each other, giving the bond a preferred length.

## Worked example

At `2.4 × 10⁻¹⁰ m`, the energy is `−8.99 × 10⁹ × (1.602 × 10⁻¹⁹)² / (2.4 × 10⁻¹⁰) ≈ −9.6 × 10⁻¹⁹ J` (made-up distance).

## When it works

A full bond energy must include short-range repulsion and the energy needed to form the ions. In a crystal, include all the other ions.

## Common mistakes

- Treating this as the full bond energy.
- Leaving out short-range repulsion.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Molecular bonds](../molecular_bonds.md)
- **Fields:** [Atomic and Molecular Physics](../../../../fields/field_atomic_and_molecular_physics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Related:** [Coulomb's law](../../../electromagnetism/electrostatics/coulombs_law/coulombs_law.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-1-types-of-molecular-bonds>: Ionic bonds and their energy
<!-- END GENERATED: links -->
