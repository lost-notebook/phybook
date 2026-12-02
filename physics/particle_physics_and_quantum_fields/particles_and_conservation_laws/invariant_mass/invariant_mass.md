---
tags: [rule, definition]
---

# Invariant mass of several particles

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
M_inv = sqrt(E_t**2 - (p_t * c_0)**2) / c_0**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `M_inv` | invariant mass | `kg` |
| `E_t` | total energy of the particles | `J` |
| `p_t` | size of their total momentum vector | `kg*m/s` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `E_t >= p_t * c_0`; `p_t >= 0`; `c_0 > 0`
- **Assumes:** energies are added and momenta are added as vectors; both totals are from the same frame and time
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Everyone measures the same invariant mass, however they're moving. Physicists use it to find short-lived particles from their decay products. For a group, it's usually **more than the sum of their rest masses**.

## Worked example

Two particles have total energy 5.0 and combined `pc₀ = 3.0`, in the same units. Their invariant mass times `c₀²` is `√(5.0² − 3.0²) = 4.0` in those units (made-up values).

## When it works

Add momenta as vectors. Their directions matter. Missing particles change the result.

## Common mistakes

- Adding only momentum sizes.
- Assuming it equals the sum of the particles' rest masses.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Particles and conservation laws](../particles_and_conservation_laws.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md), [Relativity](../../../../fields/field_relativity.md)
- **Used to derive:** [Collision energy of two particles meeting head-on](../center_of_mass_energy/center_of_mass_energy.md)
- **Related:** [Energy–momentum relation](../../../relativity/relativistic_energy_and_momentum/energy_momentum_relation/energy_momentum_relation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-9-relativistic-energy>: Relation between energy, momentum and rest mass
<!-- END GENERATED: links -->
