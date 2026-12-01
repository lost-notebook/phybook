---
tags: [rule, law]
---

# Rotational energy of a simple molecule

<!-- BEGIN GENERATED: facts -->
**Law**

```text
E_l = l * (l + 1) * hbar**2 / (2 * I)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_l` | rotational energy | `J` |
| `l` | rotation number: 0, 1, 2, ... | none |
| `hbar` | reduced Planck constant | `J*s` |
| `I` | molecule's moment of inertia | `kg*m^2` |

- **Conditions:** `l is a whole number from 0`; `hbar > 0`; `I > 0`
- **Assumes:** rigid molecule with two atoms; rotation is separate from vibration
- **Doesn't apply to:** molecules that stretch a lot as they rotate
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A molecule can only have certain rotational energies. Its lowest rotational energy is zero, unlike the zero-point energy of a vibration.

## Worked example

With `I = 1.5 × 10⁻⁴⁶ kg·m²`, level 1 has energy `1 × 2 × (1.055 × 10⁻³⁴)² / (2 × 1.5 × 10⁻⁴⁶) ≈ 7.4 × 10⁻²³ J` (made-up value).

## When it works

Fast rotation stretches a real molecule and changes its levels. Level `l` has `2l + 1` rotational states, so level 0 has one and higher levels have several.

## Common mistakes

- Using a spin number for an electron.
- Forgetting the `2l + 1` states when comparing levels.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Molecular motion](../molecular_motion.md)
- **Fields:** [Atomic and Molecular Physics](../../../../fields/field_atomic_and_molecular_physics.md), [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Related:** [Quantum harmonic oscillator](../../../quantum_mechanics/quantum_systems/quantum_oscillator/quantum_oscillator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-2-molecular-spectra>: Rotational energy levels of molecules
<!-- END GENERATED: links -->
