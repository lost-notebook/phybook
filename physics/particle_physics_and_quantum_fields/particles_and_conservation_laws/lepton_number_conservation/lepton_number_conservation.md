---
tags: [rule, law]
---

# Lepton number conservation

<!-- BEGIN GENERATED: facts -->
**Law**

```text
sum of L_j over starting particles = sum of L_j over final particles
```

| Symbol | Meaning | Unit |
|---|---|---|
| `L_j` | lepton number of one family (electron, muon or tau) for particle j | none |

- **Assumes:** isolated reaction; all starting and final particles are included; checked separately for each lepton family
- **Doesn't apply to:** proving a reaction can happen by itself; neutrino oscillations
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Electrons, muons, taus and their neutrinos are **leptons**. Each family has its own lepton number: +1 for the particle and −1 for its antiparticle. In a reaction, **each family's total stays the same**. The exception is **neutrino oscillations**, where a neutrino changes family, so family numbers change. The total lepton number of all three families together is, as far as anyone knows, conserved.

## Worked example

In neutron decay, the starting electron number is 0. After it, the electron (+1) and the electron antineutrino (−1) give `1 − 1 = 0`, so it is conserved.

## When it works

Use it, together with the other conservation laws, to check whether a reaction is allowed. Passing this check alone doesn't prove a reaction can happen.

## Common mistakes

- Forgetting the antiparticle's minus sign.
- Adding the three families together instead of checking each one.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Particles and conservation laws](../particles_and_conservation_laws.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Related:** [Baryon number conservation](../baryon_number_conservation/baryon_number_conservation.md), [Conservation of electric charge](../electric_charge_conservation/electric_charge_conservation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/11-2-particle-conservation-laws>: Lepton number for each family is conserved separately
<!-- END GENERATED: links -->
