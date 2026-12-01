---
tags: [rule, definition]
---

# Relativistic energy

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
E = gam * m * c_0**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E` | total energy of a free particle | `J` |
| `gam` | Lorentz factor | none |
| `m` | rest mass | `kg` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `gam >= 1`; `m > 0`; `c_0 > 0`
- **Assumes:** particle has mass and moves slower than light; potential energy isn't included
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A particle has **rest energy** `mc₀²` even when it isn't moving. Kinetic energy is the rest, `(γ − 1)mc₀²`.

## Worked example

At rest, 0.0010 kg has `0.0010 × (2.998 × 10⁸)² ≈ 9.0 × 10¹³ J` of rest energy (made-up mass). This doesn't mean you can turn it all into useful energy.

## When it works

At low speeds, kinetic energy is close to `mv²/2`. Add other kinds of energy separately.

## Common mistakes

- Using `mc₀²` as total energy for a moving particle.
- Thinking mass can easily be turned entirely into useful energy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Relativistic energy and momentum](../relativistic_energy_and_momentum.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md), [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md), [Nuclear Physics](../../../../fields/field_nuclear_physics.md)
- **Used to derive:** [Nuclear binding energy](../../../nuclear_physics/binding_energy/nuclear_binding_energy/nuclear_binding_energy.md), [Energy released in a nuclear reaction](../../../nuclear_physics/nuclear_reactions/nuclear_reaction_energy/nuclear_reaction_energy.md), [Estimated range of a force](../../../particle_physics_and_quantum_fields/electroweak_force/exchange_force_range/exchange_force_range.md), [Energy–momentum relation](../energy_momentum_relation/energy_momentum_relation.md)
- **Related:** [Relativistic momentum](../relativistic_momentum/relativistic_momentum.md), [Kinetic energy](../../../classical_mechanics/energy/kinetic_energy/kinetic_energy.md), [Red giant luminosity and core growth](../../../astrophysics_and_cosmology/stellar_evolution/red_giant_core_growth/red_giant_core_growth.md), [W boson mass from the Higgs field](../../../particle_physics_and_quantum_fields/higgs_mechanism/w_boson_mass/w_boson_mass.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-9-relativistic-energy>: Total and rest energy
<!-- END GENERATED: links -->
