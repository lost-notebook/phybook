---
tags: [rule, law]
---

# Quantum harmonic oscillator

<!-- BEGIN GENERATED: facts -->
**Law**

```text
E_n = (n + 1/2) * hbar * omega
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_n` | energy of level n | `J` |
| `n` | level number: 0, 1, 2, ... | none |
| `hbar` | reduced Planck constant | `J*s` |
| `omega` | classical angular frequency | `rad/s` |

- **Conditions:** `n is a whole number from 0`; `hbar > 0`; `omega > 0`
- **Assumes:** one-dimensional spring-like potential; particle moves much slower than light
- **Doesn't apply to:** large vibrations that don't follow a spring-like potential
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A quantum oscillator has evenly spaced energy levels. Even its lowest state has energy `ħω/2`, called **zero-point energy**.

## Worked example

With `ω = 1.0 × 10¹⁴ rad/s`, the lowest energy is `0.50 × 1.055 × 10⁻³⁴ × 1.0 × 10¹⁴ ≈ 5.3 × 10⁻²¹ J` (made-up frequency).

## When it works

It's a useful starting point for small molecular vibrations. Larger vibrations don't have evenly spaced levels.

## Common mistakes

- Starting at zero energy.
- Using it for large molecular vibrations without changes.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum systems](../quantum_systems.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md), [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Related:** [Simple harmonic motion](../../../classical_mechanics/oscillations/simple_harmonic_motion/simple_harmonic_motion.md), [Time-independent Schrödinger equation](../../schrodinger_equation/schrodinger_time_independent/schrodinger_time_independent.md), [Rotational energy of a simple molecule](../../../atomic_and_molecular_physics/molecular_motion/molecular_rotation/molecular_rotation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/7-5-the-quantum-harmonic-oscillator>: Energy levels of a quantum harmonic oscillator
<!-- END GENERATED: links -->
