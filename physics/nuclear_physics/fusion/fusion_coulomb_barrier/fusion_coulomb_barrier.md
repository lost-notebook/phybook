---
tags: [rule, law]
---

# Electric barrier to nuclear fusion

<!-- BEGIN GENERATED: facts -->
**Law**

```text
U = k * Z_1 * Z_2 * e**2 / r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `U` | electric potential energy | `J` |
| `k` | Coulomb constant | `N*m^2/C^2` |
| `Z_1` | protons in nucleus 1 | none |
| `Z_2` | protons in nucleus 2 | none |
| `e` | size of an electron's charge | `C` |
| `r` | distance between their centres | `m` |

- **Conditions:** `k > 0`; `Z_1 > 0`; `Z_2 > 0`; `e > 0`; `r > 0`
- **Assumes:** bare nuclei act like points or charged spheres that don't overlap; no shielding by electrons; outside the strong force's short range
- **Doesn't apply to:** fusion rates; distances where the strong force matters
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Positive nuclei repel until they're close enough for the strong force to act. Fusion can happen **without fully reaching the top** of this barrier because quantum tunnelling lets some nuclei pass through it.

## Worked example

For two hydrogen nuclei at `3.0 × 10⁻¹⁵ m`, `U = 8.99 × 10⁹ × 1 × 1 × (1.602 × 10⁻¹⁹)² / (3.0 × 10⁻¹⁵) ≈ 7.7 × 10⁻¹⁴ J` (made-up distance).

## When it works

This doesn't give the fusion rate. That also needs particle energies, tunnelling and the chance of a reaction. Nearby electrons can reduce the repulsion.

## Common mistakes

- Thinking average thermal energy must exceed the full barrier.
- Using it as a fusion reaction rate.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fusion](../fusion.md)
- **Fields:** [Nuclear Physics](../../../../fields/field_nuclear_physics.md), [Plasma Physics](../../../../fields/field_plasma_physics.md), [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Coulomb's law](../../../electromagnetism/electrostatics/coulombs_law/coulombs_law.md), [Energy released in a nuclear reaction](../../nuclear_reactions/nuclear_reaction_energy/nuclear_reaction_energy.md)

## Sources

- <https://ocw.mit.edu/courses/8-701-introduction-to-nuclear-and-particle-physics-fall-2020/64c30ac67eed358ce881c26506539bdd_MIT8_701f20_lec9.8.pdf>: The Coulomb barrier and quantum tunnelling in fusion
- <https://openstax.org/books/university-physics-volume-2/pages/7-1-electric-potential-energy>: Electric potential energy of charges
<!-- END GENERATED: links -->
