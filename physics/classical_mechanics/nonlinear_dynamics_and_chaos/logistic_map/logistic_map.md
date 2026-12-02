---
tags: [rule, definition]
---

# Logistic map

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
x_next = 4 * mu * x * (1 - x)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x_next` | population at the next step, as a fraction of the largest possible | none |
| `mu` | control parameter | none |
| `x` | population at this step, as a fraction of the largest possible | none |

- **Conditions:** `mu > 0`; `mu < 1`; `x >= 0`; `x <= 1`
- **Assumes:** the population is counted once per step, such as once a year; the population is scaled so that 1 is the largest possible
- **Doesn't apply to:** continuous-time models; mu greater than 1
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The logistic map is the simplest well-known example of **chaos**. Each step, the population grows in proportion to its size but is held back as it nears its limit. For small `mu`, it settles to one value. As `mu` grows, it starts to swing between 2 values, then 4, then 8, and finally behaves chaotically. Other books write the map in other ways, and the cited source uses `r` for a different number, so check which parameter a book means.

## Worked example

With `mu = 0.70` and `x = 0.20` (made-up values), the next step is `x_next = 4 × 0.70 × 0.20 × (1 − 0.20) = 0.448`.

## When it works

It's a model, not a law of nature. Keep `mu` between 0 and 1 and `x` between 0 and 1, so the result stays between 0 and 1. It works in whole steps, not in continuous time.

## Common mistakes

- Mixing up this form with the `r` form, where `r = 4 * mu`.
- Using `mu` greater than 1, which lets the population leave the range 0 to 1.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nonlinear dynamics and chaos](../nonlinear_dynamics_and_chaos.md)
- **Fields:** [Chaos Theory](../../../../fields/field_chaos_theory.md)
- **Used to derive:** [Steady value of the logistic map](../logistic_fixed_point/logistic_fixed_point.md)
- **Related:** [Feigenbaum ratio of period doublings](../feigenbaum_ratio/feigenbaum_ratio.md), [Lorenz equations](../lorenz_equations/lorenz_equations.md)

## Sources

- <https://ocw.mit.edu/courses/12-006j-nonlinear-dynamics-chaos-fall-2022/mit12_006jf22_lec25-27.pdf>: The logistic map in the 4·mu form, and why mu is kept between 0 and 1
<!-- END GENERATED: links -->
