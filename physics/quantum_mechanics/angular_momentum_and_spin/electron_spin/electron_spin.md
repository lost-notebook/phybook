---
tags: [rule, law]
---

# Electron spin component

<!-- BEGIN GENERATED: facts -->
**Law**

```text
S_z = m_s * hbar
```

| Symbol | Meaning | Unit |
|---|---|---|
| `S_z` | spin angular momentum along the chosen direction | `J*s` |
| `m_s` | spin number, either 1/2 or −1/2 | none |
| `hbar` | reduced Planck constant | `J*s` |

- **Conditions:** `m_s is 1/2 or -1/2`; `hbar > 0`
- **Assumes:** measuring an electron's spin along one direction
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Measuring an electron's spin along any direction gives one of **two values**. Spin is a quantum property, not a tiny ball spinning like a planet.

## Worked example

The positive value is `0.50 × 1.055 × 10⁻³⁴ ≈ 5.3 × 10⁻³⁵ J·s`.

## When it works

This gives the part along the measured direction, not the size of the total spin vector. Other particles can have different allowed values.

## Common mistakes

- Picturing an electron as a tiny spinning ball.
- Using it as the total spin size.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Angular momentum and spin](../angular_momentum_and_spin.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md), [Atomic and Molecular Physics](../../../../fields/field_atomic_and_molecular_physics.md)
- **Related:** [Electrons in a subshell](../../../atomic_and_molecular_physics/many_electron_atoms/subshell_capacity/subshell_capacity.md), [Magnetic dipole moment of a coil](../../../electromagnetism/magnetism/magnetic_dipole_moment/magnetic_dipole_moment.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/8-3-electron-spin>: Electron spin and allowed values
<!-- END GENERATED: links -->
