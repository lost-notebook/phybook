---
tags: [rule, derived]
---

# Energy–momentum relation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E**2 = (p * c_0)**2 + (m * c_0**2)**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E` | total energy | `J` |
| `p` | momentum | `kg*m/s` |
| `c_0` | speed of light in empty space | `m/s` |
| `m` | rest mass | `kg` |

- **Conditions:** `c_0 > 0`; `m >= 0`
- **Assumes:** free particle; particle with mass, for this proof
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This links energy, momentum and rest mass without using speed. It also gives `E = pc₀` for particles without rest mass. **The proof covers particles with mass.**

## Worked example

A particle has rest energy 4.0 and `pc₀ = 3.0`, in the same units. Its total energy is `√(3.0² + 4.0²) = 5.0` in those units (made-up values).

## When it works

Use it for free particles. For several particles, combine their energy and their momentum vectors first. The result is their shared invariant mass.

## Common mistakes

- Adding rest and momentum energy directly.
- Combining momentum sizes without directions.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Relativistic energy and momentum](../relativistic_energy_and_momentum.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md), [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Builds on:** [Lorentz factor](../../spacetime/lorentz_factor/lorentz_factor.md), [Relativistic momentum](../relativistic_momentum/relativistic_momentum.md), [Relativistic energy](../relativistic_energy/relativistic_energy.md)
- **Used to derive:** [Collision energy of two particles meeting head-on](../../../particle_physics_and_quantum_fields/particles_and_conservation_laws/center_of_mass_energy/center_of_mass_energy.md), [Klein–Gordon frequency of a free field](../../../particle_physics_and_quantum_fields/quantum_fields/klein_gordon_dispersion/klein_gordon_dispersion.md)
- **Related:** [Invariant mass of several particles](../../../particle_physics_and_quantum_fields/particles_and_conservation_laws/invariant_mass/invariant_mass.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-9-relativistic-energy>: Energy, momentum and rest mass
<!-- END GENERATED: links -->
