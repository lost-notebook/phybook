---
tags: [rule, law]
---

# Tunnelling through a wide, high barrier

<!-- BEGIN GENERATED: facts -->
**Law**

```text
T = 16 * (E / U_0) * (1 - E / U_0) * exp(-2 * beta * L)
beta = sqrt(2 * m * (U_0 - E)) / hbar
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | chance that the particle gets through | none |
| `E` | energy of the particle | `J` |
| `U_0` | height of the barrier | `J` |
| `beta` | how fast the wave dies away inside the barrier | `1/m` |
| `L` | width of the barrier | `m` |
| `m` | mass of the particle | `kg` |
| `hbar` | reduced Planck constant | `J*s` |

- **Conditions:** `E > 0`; `E < U_0`; `L > 0`; `m > 0`; `hbar > 0`
- **Assumes:** rectangular barrier; particle energy below the barrier height; barrier wide and high, so very few particles get through; steady stream of particles
- **Doesn't apply to:** thin or low barriers; particles with more energy than the barrier
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In quantum mechanics, a particle can sometimes pass through a barrier it doesn't have enough energy to climb. The chance falls **exponentially with the barrier's width**, so a slightly wider barrier lets far fewer through. This makes scanning tunnelling microscopes so sensitive, and it limits how thin transistor parts can be. The source works out an exact result from the Schrödinger equation; this formula is its approximation for wide, high barriers.

## Worked example

An electron with half the energy of a 1.0 eV barrier meets a barrier `2.0 × 10⁻⁹ m` wide (made-up values). Then `beta = √(2 × 9.11 × 10⁻³¹ × 0.80 × 10⁻¹⁹) / (1.055 × 10⁻³⁴) = 3.62 × 10⁹ m⁻¹` and `T = 16 × 0.50 × 0.50 × e^(−2 × 3.62 × 10⁹ × 2.0 × 10⁻⁹) = 2.1 × 10⁻⁶`.

## When it works

It's a good approximation only when very few particles get through (when `beta * L` is much bigger than 1). For thin or low barriers, use the exact result in the source. It doesn't apply if the particle has more energy than the barrier.

## Common mistakes

- Using it for thin or low barriers, where it's wrong.
- Using it when the particle's energy is above the barrier.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum systems](../quantum_systems.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md), [Nanoscience](../../../../fields/field_nanoscience.md)
- **Related:** [Particle in an infinite box](../particle_in_box/particle_in_box.md), [Time-independent Schrödinger equation](../../schrodinger_equation/schrodinger_time_independent/schrodinger_time_independent.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/7-6-the-quantum-tunneling-of-particles-through-potential-barriers>: Approximate chance of tunnelling through a wide, high barrier
<!-- END GENERATED: links -->
