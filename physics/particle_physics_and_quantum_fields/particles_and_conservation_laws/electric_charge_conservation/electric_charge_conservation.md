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
| `q_j` | charge of particle j divided by the proton's charge | none |

- **Assumes:** isolated reaction; all starting and final particles are included
- **Doesn't apply to:** proving a reaction can happen by itself
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The total electric charge stays the same in every known particle reaction. Particles can change, but their **total charge can't**. Quarks have charges of +2/3 or −1/3, and antiquarks have the opposite charges.

## Worked example

A neutron has charge 0. It decays into a proton (+1), an electron (−1) and an antineutrino (0), so the total stays `1 − 1 + 0 = 0`.

## When it works

Use it to check whether a reaction is allowed. It must also conserve energy, momentum and other required quantities, so passing this check alone **doesn't prove it can happen**.

## Common mistakes

- Leaving out an antiparticle's sign.
- Counting a proton or neutron and the quarks inside it. Use one or the other.
- Rounding thirds. Keep them as fractions.
- Thinking this one check is enough to allow a reaction.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Particles and conservation laws](../particles_and_conservation_laws.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Related:** [Energy released in a nuclear reaction](../../../nuclear_physics/nuclear_reactions/nuclear_reaction_energy/nuclear_reaction_energy.md), [Baryon number conservation](../baryon_number_conservation/baryon_number_conservation.md), [Lepton number conservation](../lepton_number_conservation/lepton_number_conservation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/11-2-particle-conservation-laws>: Conserved quantities in particle reactions
- <https://openstax.org/books/university-physics-volume-3/pages/11-3-quarks>: Electric charges of quarks and antiquarks
<!-- END GENERATED: links -->
