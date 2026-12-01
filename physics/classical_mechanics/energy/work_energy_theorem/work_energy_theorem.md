---
tags: [rule, derived]
---

# Work–energy theorem

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
W_net = K_f - K_i
```

| Symbol | Meaning | Unit |
|---|---|---|
| `W_net` | total work done by all forces | `J` |
| `K_f` | final kinetic energy | `J` |
| `K_i` | starting kinetic energy | `J` |

- **Assumes:** a single object that doesn't spin or change shape; constant mass; constant net force along a straight line, for this proof
- **Doesn't apply to:** objects that change shape; spinning, unless rotational energy and work are included
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The total work done on an object equals its change in kinetic energy. Positive work speeds it up, and negative work slows it down.

The theorem also works for changing forces. **This proof covers only a constant net force along a straight line.**

## Worked example

A 2.0 kg ball speeds up from rest to 3.0 m/s (made-up values). The total work done on it is `9.0 − 0 = 9.0 J`.

## When it works

Include the work done by **every** force. If the object changes shape, heats up or spins, some energy goes elsewhere, so you need a wider energy balance.

## Common mistakes

- Using the work done by only one force.
- Counting the work done by gravity and the change in gravitational energy in the same calculation.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Energy](../energy.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md), [Velocity and position with constant acceleration](../../motion/constant_acceleration_speed/constant_acceleration_speed.md), [Work](../work/work.md), [Kinetic energy](../kinetic_energy/kinetic_energy.md)
- **Used to derive:** [Conservation of mechanical energy](../mechanical_energy_conservation/mechanical_energy_conservation.md), [Bernoulli's equation](../../../fluid_dynamics/fluid_flow/bernoulli_equation/bernoulli_equation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/7-3-work-energy-theorem>: Total work equals the change in kinetic energy
<!-- END GENERATED: links -->
