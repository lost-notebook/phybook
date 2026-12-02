---
tags: [rule, law]
---

# Coulomb's law

<!-- BEGIN GENERATED: facts -->
**Law**

```text
F = k * q_1 * q_2 / r**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | force between the charges, positive when they push apart | `N` |
| `k` | Coulomb constant | `N*m^2/C^2` |
| `q_1` | first charge | `C` |
| `q_2` | second charge | `C` |
| `r` | distance between the charges | `m` |

- **Conditions:** `k > 0`; `r > 0`
- **Assumes:** point charges at rest; in a vacuum, or approximately in air
- **Doesn't apply to:** moving charges; charges inside other materials, unless k is adjusted
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Charges with the same sign push each other apart, and opposite charges pull together. Doubling the distance makes the force **four times weaker**. Here, `k ≈ 8.99 × 10⁹ N·m²/C²`.

## Worked example

Two charges of +1.0 µC are 0.10 m apart (made-up values). They push each other apart with `8.99 × 10⁹ × (1.0 × 10⁻⁶)² / 0.10² ≈ 0.90 N`.

## When it works

Use it for point charges at rest, or for charged spheres that don't overlap if the charge is spread evenly around their centres. Other materials can weaken the force, and moving charges need more rules.

## Common mistakes

- Using µC without converting to coulombs.
- Forgetting to square the distance.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electrostatics](../electrostatics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Used to derive:** [Hydrogen energy levels (Bohr model)](../../../atomic_and_molecular_physics/hydrogen_atom/bohr_hydrogen_energy/bohr_hydrogen_energy.md), [Electric field of a point charge](../point_charge_field/point_charge_field.md)
- **Related:** [Newton's law of gravitation](../../../classical_mechanics/gravity/universal_gravitation/universal_gravitation.md), [Attraction energy of two ions](../../../atomic_and_molecular_physics/molecular_bonds/ionic_attraction/ionic_attraction.md), [Force between two parallel wires](../../magnetism/parallel_wire_force/parallel_wire_force.md), [Electric barrier to nuclear fusion](../../../nuclear_physics/fusion/fusion_coulomb_barrier/fusion_coulomb_barrier.md), [Fine-structure constant](../../../particle_physics_and_quantum_fields/quantum_electrodynamics/fine_structure_constant/fine_structure_constant.md), [Potential from a force carried by a massive particle](../../../particle_physics_and_quantum_fields/quantum_fields/yukawa_potential/yukawa_potential.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/5-3-coulombs-law>: Coulomb's law for two point charges
<!-- END GENERATED: links -->
