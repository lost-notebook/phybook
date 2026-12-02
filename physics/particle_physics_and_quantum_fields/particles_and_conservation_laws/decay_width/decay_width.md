---
tags: [rule, definition]
---

# Decay width of an unstable particle

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Gamma = hbar / tau
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Gamma` | decay width, the spread in the particle's energy | `J` |
| `hbar` | reduced Planck constant | `J*s` |
| `tau` | mean lifetime | `s` |

- **Conditions:** `tau > 0`; `hbar > 0`
- **Assumes:** the particle decays at random, with a fixed chance per second
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An unstable particle doesn't have one exact mass. Its measured mass-energy is **spread out**, and the width of that spread is the decay width. **Short-lived particles have wide spreads**, which is how physicists find the lifetimes of particles that decay too fast to time.

## Worked example

A made-up particle with `tau = 1.0 × 10⁻²³ s` has `Gamma = 1.055 × 10⁻³⁴ / (1.0 × 10⁻²³) = 1.06 × 10⁻¹¹ J`, about 66 MeV.

## When it works

It holds when the particle decays at random with a fixed chance per second.

## Common mistakes

- Using the half-life instead of the mean lifetime.
- Using `h` instead of `hbar`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Particles and conservation laws](../particles_and_conservation_laws.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Related:** [Heisenberg uncertainty principle](../../../quantum_mechanics/operators_and_measurement/uncertainty_principle/uncertainty_principle.md), [Branching fraction of a particle decay](../branching_fraction/branching_fraction.md)

## Sources

- <https://ocw.mit.edu/courses/8-701-introduction-to-nuclear-and-particle-physics-fall-2020/dc51baa30abc155cf6194ccbcde6a0de_MIT8_701f20_lec1.4.pdf>: Particle width from its lifetime
<!-- END GENERATED: links -->
