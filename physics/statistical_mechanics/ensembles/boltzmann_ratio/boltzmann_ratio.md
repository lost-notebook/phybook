---
tags: [rule, law]
---

# Boltzmann probability ratio

<!-- BEGIN GENERATED: facts -->
**Law**

```text
P_2 / P_1 = exp(-(E_2 - E_1) / (k_B * T))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P_2` | probability of state 2 | none |
| `P_1` | probability of state 1 | none |
| `E_2` | energy of state 2 | `J` |
| `E_1` | energy of state 1 | `J` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |

- **Conditions:** `P_1 > 0`; `P_2 > 0`; `k_B > 0`; `T > 0`
- **Assumes:** system in equilibrium with surroundings at fixed temperature; each is one specific state; particle number stays fixed
- **Doesn't apply to:** systems that exchange particles; systems out of equilibrium
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

At a fixed temperature, a state with more energy is less likely. Its relative chance rises as temperature increases. If several states share an energy, count **each one**.

## Worked example

If the energy difference is `k_B T`, the higher state is `e^(−1) ≈ 0.37` times as likely as the lower one.

## When it works

Use it for individual states of a system in thermal equilibrium. Systems that can exchange particles need another rule.

## Common mistakes

- Comparing energy levels without counting how many states each one has.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Ensembles](../ensembles.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Used to derive:** [Average energy of a two-level system](../../partition_functions/two_level_energy/two_level_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/2-4-distribution-of-molecular-speeds>: Maxwell–Boltzmann distribution
<!-- END GENERATED: links -->
