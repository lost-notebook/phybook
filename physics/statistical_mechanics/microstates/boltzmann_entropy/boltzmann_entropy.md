---
tags: [rule, law]
---

# Boltzmann's entropy formula

<!-- BEGIN GENERATED: facts -->
**Law**

```text
S = k_B * log(W_m)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `S` | entropy | `J/K` |
| `k_B` | Boltzmann constant | `J/K` |
| `W_m` | number of equally likely microscopic arrangements | none |

- **Conditions:** `k_B > 0`; `W_m >= 1`
- **Assumes:** isolated system in equilibrium; each allowed arrangement is equally likely
- **Doesn't apply to:** arrangements with different probabilities
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The same overall state can have many microscopic arrangements. Entropy grows with the **logarithm** of their number, so the entropies of independent systems add up. Here, `log` is the natural logarithm (ln).

## Worked example

Doubling the number of arrangements adds `k_B ln 2 ≈ 1.38 × 10⁻²³ × ln(2) ≈ 9.6 × 10⁻²⁴ J/K`.

## When it works

Use it when every allowed arrangement is equally likely. If their chances differ, use a probability-based entropy formula.

## Common mistakes

- Using base-10 logarithms.
- Calling entropy "disorder" without saying which arrangements you're counting.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Microstates](../microstates.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Related:** [Entropy change at constant temperature](../../../thermodynamics_and_heat_transfer/entropy/entropy_change/entropy_change.md), [Information entropy (Shannon)](../../../quantum_mechanics/quantum_information/shannon_entropy/shannon_entropy.md), [Entropy of a quantum state (von Neumann)](../../../quantum_mechanics/quantum_information/von_neumann_entropy/von_neumann_entropy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-7-entropy-on-a-microscopic-scale>: Entropy and the number of microstates
<!-- END GENERATED: links -->
