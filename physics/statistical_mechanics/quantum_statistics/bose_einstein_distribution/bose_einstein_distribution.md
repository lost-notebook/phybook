---
tags: [rule, law]
---

# Bose–Einstein distribution

<!-- BEGIN GENERATED: facts -->
**Law**

```text
f_n = 1 / (exp((E - mu_c) / (k_B * T)) - 1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_n` | average number of particles in one state | none |
| `E` | energy of the state | `J` |
| `mu_c` | chemical potential | `J` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |

- **Conditions:** `E > mu_c`; `k_B > 0`; `T > 0`
- **Assumes:** identical particles that don't interact; thermal equilibrium; one specific state
- **Doesn't apply to:** particles with strong interactions; systems out of equilibrium
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the average number of bosons in **one quantum state**. Many identical bosons can share a state. Each state's energy must be **greater than** the chemical potential for this formula to work.

## Worked example

When `E − μ = k_B T`, the average is `1 / (e^(1) − 1) ≈ 0.58`.

## When it works

Use it for each state. Count states with the same energy separately. The chemical potential can change with temperature and particle number.

## Common mistakes

- Giving the number at an energy without counting its states.
- Using it when `E` isn't above `μ`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum statistics](../quantum_statistics.md)
- **Also in:** [Quantum mechanics](../../../quantum_mechanics/quantum_mechanics.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md), [Photonics](../../../../fields/field_photonics.md)

## Sources

- <https://ocw.mit.edu/courses/8-06-quantum-physics-iii-spring-2016/6e02558ecf4b7af37d2cdff550fc0f71_MIT8_06S16_chap4.pdf>: Identical particles and Bose and Fermi distributions
<!-- END GENERATED: links -->
