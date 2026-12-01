---
tags: [rule, law]
---

# Fermi–Dirac distribution

<!-- BEGIN GENERATED: facts -->
**Law**

```text
f_n = 1 / (exp((E - mu_c) / (k_B * T)) + 1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_n` | average number of particles in one state | none |
| `E` | energy of the state | `J` |
| `mu_c` | chemical potential | `J` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |

- **Conditions:** `k_B > 0`; `T > 0`
- **Assumes:** identical particles that don't interact; thermal equilibrium; one specific state
- **Doesn't apply to:** particles with strong interactions; systems out of equilibrium
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the average number of fermions, such as electrons in **one quantum state**. No more than **one** identical fermion can be in each state, so its average number is between 0 and 1.

## Worked example

When `E = μ`, the average is `1 / (1 + 1) = 0.50`.

## When it works

Use it for each state. Count states with the same energy separately. The chemical potential can change with temperature and particle number.

## Common mistakes

- Giving the number at an energy without counting its states.
- Thinking the average can be more than 1 for one fermion state.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum statistics](../quantum_statistics.md)
- **Also in:** [Quantum mechanics](../../../quantum_mechanics/quantum_mechanics.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md), [Solid-State Physics](../../../../fields/field_solid_state_physics.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-4-free-electron-model-of-metals>: Filling electron energy states
<!-- END GENERATED: links -->
