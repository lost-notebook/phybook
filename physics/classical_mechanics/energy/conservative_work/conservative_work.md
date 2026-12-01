---
tags: [rule, definition]
---

# Work and potential energy

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
W_c = -(U_f - U_i)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `W_c` | work done by the conservative force | `J` |
| `U_f` | final potential energy | `J` |
| `U_i` | starting potential energy | `J` |

- **Assumes:** the force is conservative, so its work doesn't depend on the path
- **Doesn't apply to:** friction, air drag and other non-conservative forces
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When gravity or an ideal spring does positive work, its stored potential energy goes down by the same amount. This is how changes in potential energy are defined.

## Worked example

As a ball falls, its gravitational energy drops from 98 J to 48 J (made-up values). Gravity does `−(48 − 98) = 50 J` of work.

## When it works

Use it only for conservative forces, such as gravity and ideal springs. Friction and air drag don't have a potential energy.

## Common mistakes

- Using it for friction.
- Dropping the minus sign.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Energy](../energy.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Used to derive:** [Conservation of mechanical energy](../mechanical_energy_conservation/mechanical_energy_conservation.md), [Bernoulli's equation](../../../fluid_dynamics/fluid_flow/bernoulli_equation/bernoulli_equation.md)
- **Related:** [Work](../work/work.md), [Gravitational energy near the Earth's surface](../gravitational_potential_energy/gravitational_potential_energy.md), [Energy stored in a spring](../spring_potential_energy/spring_potential_energy.md), [Newton's law from a Lagrangian](../../lagrangian_and_hamiltonian_mechanics/lagrangian_particle/lagrangian_particle.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/8-1-potential-energy-of-a-system>: Change in potential energy as the negative of the work done
<!-- END GENERATED: links -->
