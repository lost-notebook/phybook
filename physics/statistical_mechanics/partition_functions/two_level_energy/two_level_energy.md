---
tags: [rule, derived]
---

# Average energy of a two-level system

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
U = eps_l / (exp(eps_l / (k_B * T)) + 1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `U` | average energy | `J` |
| `eps_l` | energy of the upper state above the lower state | `J` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |

- **Conditions:** `eps_l >= 0`; `k_B > 0`; `T > 0`
- **Assumes:** one state at each level; lower energy is zero; thermal equilibrium at fixed temperature
- **Doesn't apply to:** levels with several states
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A two-level system can have energy 0 or `ε`. Lean uses the Boltzmann ratio and the fact that both probabilities **add up to 1**. The sum used to balance these probabilities is called the partition function.

## Worked example

When `ε = k_B T`, the average energy is `1 / (e^(1) + 1) ≈ 0.27` times `ε`.

## When it works

Use it when each level has one state. If one level has several states, include them all. At positive temperatures, the average can't be more than half of `ε`.

## Common mistakes

- Using it when levels have different numbers of states.
- Treating the average as the energy measured each time.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Partition functions](../partition_functions.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md)
- **Builds on:** [Boltzmann probability ratio](../../ensembles/boltzmann_ratio/boltzmann_ratio.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/2-4-distribution-of-molecular-speeds>: Maxwell–Boltzmann distribution
<!-- END GENERATED: links -->
