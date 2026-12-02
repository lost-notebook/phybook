---
tags: [rule, law]
---

# Heisenberg uncertainty principle

<!-- BEGIN GENERATED: facts -->
**Law**

```text
dx * dp >= hbar / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dx` | standard deviation of position | `m` |
| `dp` | standard deviation of momentum | `kg*m/s` |
| `hbar` | reduced Planck constant | `J*s` |

- **Conditions:** `dx > 0`; `dp > 0`; `hbar > 0`
- **Assumes:** both values are for the same state and direction
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A quantum state can't have both exact position and exact momentum in the same direction. This is a property of the **state**, not just a limit of our instruments.

## Worked example

If position has a spread of `1.0 × 10⁻¹⁰ m`, momentum's spread is at least `1.055 × 10⁻³⁴ / (2 × 1.0 × 10⁻¹⁰) ≈ 5.3 × 10⁻²⁵ kg·m/s` (made-up position spread).

## When it works

Use standard deviations. Position in one direction and momentum in another don't have this limit.

## Common mistakes

- Treating it only as measurement error.
- Using guessed errors instead of standard deviations.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Operators and measurement](../operators_and_measurement.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Related:** [Estimated range of a force](../../../particle_physics_and_quantum_fields/electroweak_force/exchange_force_range/exchange_force_range.md), [Decay width of an unstable particle](../../../particle_physics_and_quantum_fields/particles_and_conservation_laws/decay_width/decay_width.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/7-2-the-heisenberg-uncertainty-principle>: Position and momentum uncertainty
<!-- END GENERATED: links -->
