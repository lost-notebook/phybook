---
tags: [rule, law]
---

# De Broglie wavelength

<!-- BEGIN GENERATED: facts -->
**Law**

```text
lam = h / p
```

| Symbol | Meaning | Unit |
|---|---|---|
| `lam` | wavelength | `m` |
| `h` | Planck constant | `J*s` |
| `p` | size of the momentum | `kg*m/s` |

- **Conditions:** `h > 0`; `p > 0`
- **Assumes:** particle state has nearly one momentum
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Particles also show wave behaviour. Larger momentum means a shorter wavelength. Everyday objects have wavelengths far too small for us to notice.

## Worked example

An electron with momentum `1.0 × 10⁻²⁴ kg·m/s` has wavelength `6.626 × 10⁻³⁴ / (1.0 × 10⁻²⁴) ≈ 6.6 × 10⁻¹⁰ m` (made-up momentum).

## When it works

Use relativistic momentum at high speeds. A state with several momenta doesn't have one exact wavelength.

## Common mistakes

- Using ordinary `mv` near the speed of light.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum states](../quantum_states.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Related:** [Photon energy](../photon_energy/photon_energy.md), [Klein–Gordon frequency of a free field](../../../particle_physics_and_quantum_fields/quantum_fields/klein_gordon_dispersion/klein_gordon_dispersion.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/6-5-de-broglies-matter-waves>: De Broglie wavelength
<!-- END GENERATED: links -->
