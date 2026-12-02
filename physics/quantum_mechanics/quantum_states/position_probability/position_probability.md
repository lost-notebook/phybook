---
tags: [rule, definition]
---

# Probability of finding a particle

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
P = integral of abs(psi)**2 from x_1 to x_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | probability of finding the particle in the interval | none |
| `psi` | one-dimensional wave function, whose squared size has total area 1 | `1/m^0.5` |
| `x_1` | start of the interval | `m` |
| `x_2` | end of the interval | `m` |

- **Conditions:** `x_1 <= x_2`
- **Assumes:** one particle moving in one direction; total probability is 1
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The wave function's squared size gives probability **per metre**. Add it up over an interval to find the chance of finding the particle there.

## Worked example

If probability is spread evenly over 1.0 m, the chance of finding the particle in a 0.20 m section is `0.20 / 1.0 = 0.20` (made-up values).

## When it works

The whole probability must add up to 1. The chance of finding a particle at one exact point is zero for an ordinary wave function.

## Common mistakes

- Treating the wave function itself as probability.
- Forgetting to check that total probability is 1.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum states](../quantum_states.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Related:** [Measurement chances for a qubit](../../quantum_information/qubit_probabilities/qubit_probabilities.md), [Particle in an infinite box](../../quantum_systems/particle_in_box/particle_in_box.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/7-1-wave-functions>: Wave functions and probability
<!-- END GENERATED: links -->
