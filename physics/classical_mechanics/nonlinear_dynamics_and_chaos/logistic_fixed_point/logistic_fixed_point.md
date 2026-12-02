---
tags: [rule, derived]
---

# Steady value of the logistic map

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
x_s = 1 - 1 / (4 * mu)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x_s` | steady value that the map returns unchanged, other than 0 | none |
| `mu` | control parameter | none |

- **Conditions:** `mu > 1/4`; `mu < 1`
- **Assumes:** the logistic map; the steady value is not 0
- **Doesn't apply to:** mu of 1/4 or less
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A **fixed point** is a value that the map turns into itself, so the population stops changing. Apart from 0, the logistic map has one fixed point. It exists between 0 and 1 when `mu` is more than 1/4. The source shows it is **stable only for `mu` between 1/4 and 3/4**. Above 3/4, the population starts to swing between two values instead.

## Worked example

With `mu = 0.50` (made-up value), the steady value is `x_s = 1 − 1 / (4 × 0.50) = 0.50`. Check: `4 × 0.50 × 0.50 × (1 − 0.50) = 0.50`.

## When it works

Use it to find where the logistic map can settle. It doesn't say whether the population actually settles there: check the stability range too.

## Common mistakes

- Assuming the population always settles at this value, even when `mu` is more than 3/4.
- Using it for `mu` of 1/4 or less, where it isn't between 0 and 1.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nonlinear dynamics and chaos](../nonlinear_dynamics_and_chaos.md)
- **Fields:** [Chaos Theory](../../../../fields/field_chaos_theory.md)
- **Builds on:** [Logistic map](../logistic_map/logistic_map.md)

## Sources

- <https://ocw.mit.edu/courses/12-006j-nonlinear-dynamics-chaos-fall-2022/mit12_006jf22_lec25-27.pdf>: The fixed points 0 and 1 − 1/(4·mu), and when the non-zero one is stable
<!-- END GENERATED: links -->
