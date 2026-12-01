---
tags: [rule, law]
---

# Baryon number conservation

<!-- BEGIN GENERATED: facts -->
**Law**

```text
sum of b_j over starting particles = sum of b_j over final particles
```

| Symbol | Meaning | Unit |
|---|---|---|
| `b_j` | baryon number of particle j | none |

- **Assumes:** isolated reaction; all starting and final particles are included; rare theoretical changes aren't included
- **Doesn't apply to:** proving a reaction can happen by itself; theories where baryon number changes
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Protons and neutrons have baryon number +1, while their antiparticles have −1. **No experiment has confirmed a change in total baryon number.** Some theories allow extremely rare changes.

## Worked example

In neutron decay, the neutron (+1) becomes a proton (+1). The electron and antineutrino are both 0, so the total stays 1.

## When it works

Use it to check whether a reaction is allowed. It must also conserve energy, momentum and other required quantities, so passing this check alone **doesn't prove it can happen**.

## Common mistakes

- Leaving out an antiparticle's sign.
- Thinking this one check is enough to allow a reaction.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Particles and conservation laws](../particles_and_conservation_laws.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md), [Nuclear Physics](../../../../fields/field_nuclear_physics.md)
- **Related:** [Conservation of electric charge](../electric_charge_conservation/electric_charge_conservation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/11-2-particle-conservation-laws>: Conserved quantities in particle reactions
<!-- END GENERATED: links -->
