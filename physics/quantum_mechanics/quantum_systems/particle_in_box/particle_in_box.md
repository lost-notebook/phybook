---
tags: [rule, derived]
---

# Particle in an infinite box

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E_n = n**2 * pi**2 * hbar**2 / (2 * m * L**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_n` | energy of level n | `J` |
| `n` | level number: 1, 2, 3, ... | none |
| `hbar` | reduced Planck constant | `J*s` |
| `m` | particle mass | `kg` |
| `L` | box length | `m` |

- **Conditions:** `n is a whole number from 1`; `hbar > 0`; `m > 0`; `L > 0`
- **Assumes:** one-dimensional box with infinitely high walls; zero potential energy inside; particle moves much slower than light
- **Doesn't apply to:** walls that aren't infinitely high; particles close to the speed of light
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A particle trapped in a box can only have certain energies. Its lowest energy is above zero. Waves must be zero at both walls, so `ψ = A sin(nπx/L)`. Lean puts this solution into the Schrödinger equation. It extends the same wave beyond the box **only to simplify the derivatives**.

## Worked example

For an electron in a `1.0 × 10⁻⁹ m` box, the lowest energy is `π² × (1.055 × 10⁻³⁴)² / (2 × 9.109 × 10⁻³¹ × (1.0 × 10⁻⁹)²) ≈ 6.0 × 10⁻²⁰ J`, or about 0.38 eV (made-up box length).

## When it works

Real walls aren't infinitely high, so the particle's wave can extend beyond them. `n = 0` would give no particle, so it isn't allowed.

## Common mistakes

- Allowing `n = 0`.
- Using the sine wave outside the real box. Its actual value there is zero.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum systems](../quantum_systems.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Builds on:** [Time-independent Schrödinger equation](../../schrodinger_equation/schrodinger_time_independent/schrodinger_time_independent.md)
- **Related:** [Standing waves on a string](../../../waves_and_acoustics/standing_waves/string_standing_wave/string_standing_wave.md), [Probability of finding a particle](../../quantum_states/position_probability/position_probability.md), [Tunnelling through a wide, high barrier](../barrier_tunnelling/barrier_tunnelling.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/7-4-the-quantum-particle-in-a-box>: Wave functions and energies in a box
<!-- END GENERATED: links -->
