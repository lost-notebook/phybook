---
tags: [rule, law]
---

# Conservation of electric charge

<!-- BEGIN GENERATED: facts -->
**Law**

```text
sum of q_j over starting particles = sum of q_j over final particles
```

| Symbol | Meaning | Unit |
|---|---|---|
| `q_j` | electric charge, using units of proton charge of particle j | none |

- **Assumes:** isolated reaction; all starting and final particles are included
- **Doesn't apply to:** proving a reaction can happen by itself
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The total electric charge stays the same in every known particle reaction. Particles can change, but their **total charge can't**.

## Worked example

A neutron has charge 0. It decays into a proton (+1), an electron (−1) and an antineutrino (0), so the total stays `1 − 1 + 0 = 0`.

## When it works

Use it to check whether a reaction is allowed. It must also conserve energy, momentum and other required quantities, so passing this check alone **doesn't prove it can happen**.

## Common mistakes

- Leaving out an antiparticle's sign.
- Thinking this one check is enough to allow a reaction.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Particles and conservation laws](../particles_and_conservation_laws.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Related:** [Energy released in a nuclear reaction](../../../nuclear_physics/nuclear_reactions/nuclear_reaction_energy/nuclear_reaction_energy.md), [Baryon number conservation](../baryon_number_conservation/baryon_number_conservation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/11-2-particle-conservation-laws>: Conserved quantities in particle reactions
<!-- END GENERATED: links -->
