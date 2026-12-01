---
tags: [rule, definition]
---

# Relativistic momentum

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
p = gam * m * v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p` | momentum | `kg*m/s` |
| `gam` | Lorentz factor | none |
| `m` | rest mass | `kg` |
| `v` | velocity | `m/s` |

- **Conditions:** `gam >= 1`; `m > 0`
- **Assumes:** particle has mass and moves slower than light
- **Doesn't apply to:** particles without rest mass
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

At high speeds, momentum grows faster than ordinary `mv`. This is the momentum conserved in collisions that need special relativity.

## Worked example

A 1.0 kg object at `0.60c_0` has momentum `1.25 × 1.0 × 0.60 × 2.998 × 10⁸ ≈ 2.2 × 10⁸ kg·m/s` (made-up mass).

## When it works

At everyday speeds, it's almost `mv`. Photons have momentum but no rest mass, so use photon momentum instead.

## Common mistakes

- Increasing the rest mass as well as using `γ`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Relativistic energy and momentum](../relativistic_energy_and_momentum.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md), [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Used to derive:** [Energy–momentum relation](../energy_momentum_relation/energy_momentum_relation.md)
- **Related:** [Lorentz factor](../../spacetime/lorentz_factor/lorentz_factor.md), [Momentum](../../../classical_mechanics/momentum/linear_momentum/linear_momentum.md), [Relativistic energy](../relativistic_energy/relativistic_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-8-relativistic-momentum>: Relativistic momentum
<!-- END GENERATED: links -->
