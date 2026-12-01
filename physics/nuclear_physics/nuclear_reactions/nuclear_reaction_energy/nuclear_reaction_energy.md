---
tags: [rule, derived]
---

# Energy released in a nuclear reaction

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Q = (m_i - m_f) * c_0**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | released energy, negative if energy must be added | `J` |
| `m_i` | total starting rest mass | `kg` |
| `m_f` | total final rest mass | `kg` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `m_i >= 0`; `m_f >= 0`; `c_0 > 0`
- **Assumes:** isolated reaction; all starting and final particles are included; Q means the change in total kinetic energy, including light
- **Doesn't apply to:** finding the full minimum starting energy
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If final particles have **less total rest mass**, a reaction can release energy. This covers decay, fission and fusion. Lean uses conservation of total energy, including kinetic energy and light.

## Worked example

If total mass falls by `3.0 × 10⁻²⁹ kg`, the reaction releases `3.0 × 10⁻²⁹ × (2.998 × 10⁸)² ≈ 2.7 × 10⁻¹² J` (made-up value).

## When it works

Include **every** particle. If you use atomic masses, make sure electrons balance. A negative `Q` doesn't give the full starting energy needed, because the reaction must also conserve momentum. This rule doesn't explain how to build or use nuclear devices.

## Common mistakes

- Leaving out light or neutrinos.
- Using only the negative `Q` value as the minimum starting energy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nuclear reactions](../nuclear_reactions.md)
- **Fields:** [Nuclear Physics](../../../../fields/field_nuclear_physics.md), [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Builds on:** [Relativistic energy](../../../relativity/relativistic_energy_and_momentum/relativistic_energy/relativistic_energy.md)
- **Used to derive:** [Fission energy from binding energies](../../fission/fission_energy/fission_energy.md)
- **Related:** [Nuclear binding energy](../../binding_energy/nuclear_binding_energy/nuclear_binding_energy.md), [Radioactive decay](../../radioactivity/radioactive_decay/radioactive_decay.md), [Electric barrier to nuclear fusion](../../fusion/fusion_coulomb_barrier/fusion_coulomb_barrier.md), [Conservation of electric charge](../../../particle_physics_and_quantum_fields/particles_and_conservation_laws/electric_charge_conservation/electric_charge_conservation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/10-4-nuclear-reactions>: Energy in nuclear reactions
- <https://openstax.org/books/university-physics-volume-3/pages/10-5-fission>: Energy released by fission
- <https://openstax.org/books/university-physics-volume-3/pages/10-6-nuclear-fusion>: Energy released by fusion
<!-- END GENERATED: links -->
