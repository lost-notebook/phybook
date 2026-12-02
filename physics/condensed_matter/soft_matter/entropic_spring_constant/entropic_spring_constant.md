---
tags: [rule, law]
---

# Spring constant of a flexible polymer chain

<!-- BEGIN GENERATED: facts -->
**Law**

```text
J = 3 * k_B * T / R2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `J` | spring constant for pulling the chain's ends apart | `N/m` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |
| `R2` | mean-square distance between the chain's ends when not pulled | `m^2` |

- **Conditions:** `k_B > 0`; `T > 0`; `R2 > 0`
- **Assumes:** long, flexible chain with many segments; small stretch compared with its full length
- **Doesn't apply to:** stretches close to the chain's full length
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Pulling a crumpled chain straight reduces the number of shapes it can take, so its **entropy** drops. This makes it pull back like a spring. Unlike a metal spring, it gets **stiffer when warmer**. Rubber bands behave like this.

## Worked example

A made-up chain at 300 K has `R2 = 1.0 × 10⁻¹⁴ m²`. Its spring constant is `J = 3 × 1.38 × 10⁻²³ × 300 / (1.0 × 10⁻¹⁴) = 1.24 × 10⁻⁶ N/m`.

## When it works

Use it for small stretches. Near full stretch, the chain becomes much stiffer than this.

## Common mistakes

- Using it for large stretches.
- Expecting it to get softer when warmer.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Soft matter](../soft_matter.md)
- **Also in:** [Statistical mechanics](../../../statistical_mechanics/statistical_mechanics.md)
- **Fields:** [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md), [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md)
- **Related:** [Size of a flexible polymer chain](../freely_jointed_chain_size/freely_jointed_chain_size.md), [Hooke's law for a spring](../../../classical_mechanics/forces/spring_force/spring_force.md)

## Sources

- <https://ocw.mit.edu/courses/8-592j-statistical-physics-in-biology-spring-2011/afed9fbb5156284a97009a780f56a8a2_MIT8_592JS11_lec10.pdf>: A flexible chain acts as a spring with constant 3kT/⟨R²⟩
<!-- END GENERATED: links -->
