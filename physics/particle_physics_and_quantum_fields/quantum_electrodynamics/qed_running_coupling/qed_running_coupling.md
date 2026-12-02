---
tags: [rule, law]
---

# Strength of electromagnetism at high energy

<!-- BEGIN GENERATED: facts -->
**Law**

```text
alpha_q = alpha_0 * (1 + alpha_0 / (3 * pi) * log(Q**2 / (m * c_0)**2))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `alpha_q` | effective fine-structure constant at momentum transfer Q | none |
| `alpha_0` | fine-structure constant at low energy | none |
| `Q` | size of the four-momentum transferred in scattering, so Q**2 = \|q**2\| | `kg*m/s` |
| `m` | mass of the electron | `kg` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `alpha_0 > 0`; `m > 0`; `c_0 > 0`; `Q > m * c_0`
- **Assumes:** momentum transfer much larger than m * c_0; only the first correction from electron–positron pairs
- **Doesn't apply to:** particles made from collision energy (timelike momentum transfer); low momentum transfer; energies where other charged particles matter
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Empty space is full of short-lived electron–positron pairs, which partly **screen** an electric charge. Probing closer, with more momentum, gets past some of this screening, so electromagnetism looks **slightly stronger at high energy**.

## Worked example

For a made-up collision with `Q / (m * c_0) = 1.0 × 10⁵`, `alpha_q = 0.0073 × (1 + 0.0073 / (3π) × ln(1.0 × 10¹⁰)) = 0.0074`.

## When it works

It is the first correction only and needs `Q` much larger than the electron's `m * c_0`. At very high energy, other charged particles also add to the screening.

## Common mistakes

- Using it at low momentum transfer.
- Forgetting that other charged particles add to the change at higher energies.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum electrodynamics](../quantum_electrodynamics.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Related:** [Fine-structure constant](../fine_structure_constant/fine_structure_constant.md), [Strength of the strong force](../../strong_force/strong_coupling/strong_coupling.md)

## Sources

- <https://ocw.mit.edu/courses/8-701-introduction-to-nuclear-and-particle-physics-fall-2020/b8c3b6df081f29cf3584208c0448f7c9_MIT8_701f20_lec5.5.pdf>: First correction to the electromagnetic coupling at high momentum transfer
<!-- END GENERATED: links -->
