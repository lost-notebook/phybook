---
tags: [rule, definition]
---

# Fine-structure constant

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
alpha = k * e**2 / (hbar * c_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `alpha` | fine-structure constant at low energy | none |
| `k` | Coulomb constant | `N*m^2/C^2` |
| `e` | size of an electron's charge | `C` |
| `hbar` | reduced Planck constant | `J*s` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `k > 0`; `e > 0`; `hbar > 0`; `c_0 > 0`
- **Assumes:** low-energy limit
- **Doesn't apply to:** high energies without allowing for its changing strength
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This number shows how strong electromagnetic interactions are. At low energy, it's about **1/137** and has no unit.

## Worked example

`α ≈ 8.988 × 10⁹ × (1.602 × 10⁻¹⁹)² / (1.0546 × 10⁻³⁴ × 2.998 × 10⁸) ≈ 0.0073`, or about 1/137.

## When it works

The effective strength changes with energy, so use the definition that matches your calculation.

## Common mistakes

- Expecting the same effective strength at every energy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum electrodynamics](../quantum_electrodynamics.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md), [Atomic and Molecular Physics](../../../../fields/field_atomic_and_molecular_physics.md)
- **Related:** [Coulomb's law](../../../electromagnetism/electrostatics/coulombs_law/coulombs_law.md), [Couplings of the electroweak force](../../electroweak_force/electroweak_mixing/electroweak_mixing.md), [Strength of electromagnetism at high energy](../qed_running_coupling/qed_running_coupling.md), [Strength of the strong force](../../strong_force/strong_coupling/strong_coupling.md)

## Sources

- <https://physics.nist.gov/cuu/Constants/alpha.html>: The fine-structure constant
<!-- END GENERATED: links -->
