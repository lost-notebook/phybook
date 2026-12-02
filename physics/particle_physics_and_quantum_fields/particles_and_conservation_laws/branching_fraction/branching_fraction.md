---
tags: [rule, definition]
---

# Branching fraction of a particle decay

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
B_i = Gamma_i / Gamma
```

| Symbol | Meaning | Unit |
|---|---|---|
| `B_i` | share of decays that go one way | none |
| `Gamma_i` | partial width for that way | `J` |
| `Gamma` | total decay width | `J` |

- **Conditions:** `Gamma > 0`; `Gamma_i >= 0`
- **Assumes:** the total width is the sum of the partial widths
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Many particles can decay in several ways. The **branching fraction** is the share of decays that go a particular way. All the branching fractions of a particle add up to 1.

## Worked example

A made-up particle has a total width of `4.0 × 10⁻¹³ J` and a partial width of `1.0 × 10⁻¹³ J` for one way, so `B_i = 1.0 × 10⁻¹³ / (4.0 × 10⁻¹³) = 0.25`.

## When it works

All ways of decaying must be counted in the total width.

## Common mistakes

- Leaving some ways of decaying out of the total width.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Particles and conservation laws](../particles_and_conservation_laws.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Related:** [Decay width of an unstable particle](../decay_width/decay_width.md)

## Sources

- <https://ocw.mit.edu/courses/8-701-introduction-to-nuclear-and-particle-physics-fall-2020/dc51baa30abc155cf6194ccbcde6a0de_MIT8_701f20_lec1.4.pdf>: Branching fraction as partial width over total width
<!-- END GENERATED: links -->
