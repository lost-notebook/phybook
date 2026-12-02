---
tags: [rule, derived]
---

# Collision energy of two particles meeting head-on

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
W**2 = 2 * (E_1 * E_2 + (p_1 * c_0) * (p_2 * c_0)) + (m_1 * c_0**2)**2 + (m_2 * c_0**2)**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `W` | total energy in the centre-of-mass frame | `J` |
| `E_1` | total energy of the first particle | `J` |
| `E_2` | total energy of the second particle | `J` |
| `p_1` | size of the first particle's momentum | `kg*m/s` |
| `p_2` | size of the second particle's momentum | `kg*m/s` |
| `m_1` | rest mass of the first particle | `kg` |
| `m_2` | rest mass of the second particle | `kg` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `c_0 > 0`; `p_1 >= 0`; `p_2 >= 0`
- **Assumes:** the particles meet head-on, moving in opposite directions
- **Doesn't apply to:** a beam hitting a still target; collisions at an angle
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When two particles collide, only the energy in the **centre-of-mass frame** can make new particles. This is why colliders smash two beams head-on: **all of their energy can be used**, while firing a beam at a still target wastes most of it.

## Worked example

Two made-up protons of `1.0 × 10⁻⁶ J` each meet head-on at speeds where `p * c_0` is nearly equal to `E`. Ignoring their small rest energy, `W² = 2 × (1.0 × 10⁻⁶ × 1.0 × 10⁻⁶ + 1.0 × 10⁻⁶ × 1.0 × 10⁻⁶) = 4.0 × 10⁻¹²`, so `W = 2.0 × 10⁻⁶ J`.

## When it works

Proved here for a head-on collision. For a still target or collisions at an angle, the momentum term changes.

## Common mistakes

- Using it for a beam hitting a still target.
- Adding the two beam energies without checking that they meet head-on.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Particles and conservation laws](../particles_and_conservation_laws.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md), [Relativity](../../../../fields/field_relativity.md)
- **Builds on:** [Invariant mass of several particles](../invariant_mass/invariant_mass.md), [Energy–momentum relation](../../../relativity/relativistic_energy_and_momentum/energy_momentum_relation/energy_momentum_relation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/11-4-particle-accelerators-and-detectors>: Centre-of-mass energy of two colliding particles
<!-- END GENERATED: links -->
