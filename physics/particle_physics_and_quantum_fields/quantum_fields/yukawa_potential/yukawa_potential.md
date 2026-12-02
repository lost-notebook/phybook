---
tags: [rule, law]
---

# Potential from a force carried by a massive particle

<!-- BEGIN GENERATED: facts -->
**Law**

```text
phi = Q / (4 * pi * eps_0 * r) * exp(-m * c_0 * r / hbar)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `phi` | potential at distance r | `V` |
| `Q` | source charge | `C` |
| `eps_0` | permittivity of empty space | `F/m` |
| `r` | distance from the source | `m` |
| `m` | mass of the particle that carries the force | `kg` |
| `c_0` | speed of light in empty space | `m/s` |
| `hbar` | reduced Planck constant | `J*s` |

- **Conditions:** `eps_0 > 0`; `r > 0`; `m >= 0`; `hbar > 0`
- **Assumes:** source that doesn't move and is very small; free field of a particle with mass
- **Doesn't apply to:** moving sources
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When the particle that carries a force has mass, the force **dies away exponentially** beyond a range of `hbar / (m * c_0)`. With a massless carrier, like the photon, it becomes the ordinary Coulomb potential. This explains why the weak force has such a short range.

## Worked example

For a made-up carrier with a range `hbar / (m * c_0) = 1.4 × 10⁻¹⁵ m`, at `r = 2.8 × 10⁻¹⁵ m` the potential is `e^(−2.8 / 1.4) = 0.135` times the Coulomb potential.

## When it works

It is the static solution of the field equation with a mass term. The source writes it with an electric-style charge; for other forces, `Q / eps_0` is replaced by that force's own coupling.

## Common mistakes

- Forgetting that the range uses `hbar`, not `h`.
- Using it for moving sources.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum fields](../quantum_fields.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md), [Nuclear Physics](../../../../fields/field_nuclear_physics.md)
- **Related:** [Estimated range of a force](../../electroweak_force/exchange_force_range/exchange_force_range.md), [Klein–Gordon frequency of a free field](../klein_gordon_dispersion/klein_gordon_dispersion.md), [Coulomb's law](../../../electromagnetism/electrostatics/coulombs_law/coulombs_law.md)

## Sources

- <https://ocw.mit.edu/courses/8-701-introduction-to-nuclear-and-particle-physics-fall-2020/f9d46566c4cb8fd1c232af2f9ceaf511_MIT8_701f20_lec1.3.pdf>: Potential of a static source when the field has a mass term
<!-- END GENERATED: links -->
