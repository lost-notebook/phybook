---
tags: [rule, definition]
---

# Growth of a small difference in a chaotic system

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
eps_t = eps_0 * exp(lam * t)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `eps_t` | difference between two nearby states after time t, in the state's own scaled unit | none |
| `eps_0` | starting difference, in the same unit | none |
| `lam` | largest Lyapunov exponent | `1/s` |
| `t` | time | `s` |

- **Conditions:** `eps_0 > 0`; `t >= 0`
- **Assumes:** the difference stays small; lam is averaged over a long time
- **Doesn't apply to:** differences as large as the system's whole range
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a chaotic system, two states that start very close drift apart **exponentially fast**. The **Lyapunov exponent** `lam` sets how fast. If it's positive, tiny errors grow quickly, which is why long-range weather forecasts are hard. If it's negative, nearby states come together. The source gives this growth as an approximation that holds on average over a long time, not exactly at every moment.

## Worked example

With `lam = 0.90 /s`, a starting difference of `1.0 × 10⁻⁶` and `t = 10 s` (made-up values), the difference becomes `eps_t = 1.0 × 10⁻⁶ × e^(0.90 × 10) = 8.1 × 10⁻³`.

## When it works

It works only while the difference is small. Once it is as large as the region the system moves around in, it stops growing. `lam` is an average over a long time, so short stretches can grow faster or slower. This version counts time in seconds; for a map that works in steps, `lam` is per step instead.

## Common mistakes

- Using it after the difference has become large.
- Using a log other than the natural log when working out `lam`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nonlinear dynamics and chaos](../nonlinear_dynamics_and_chaos.md)
- **Fields:** [Chaos Theory](../../../../fields/field_chaos_theory.md)

## Sources

- <https://ocw.mit.edu/courses/12-006j-nonlinear-dynamics-chaos-fall-2022/mit12_006jf22_lec24.pdf>: Separation of nearby states grows or shrinks exponentially, set by the largest Lyapunov exponent
<!-- END GENERATED: links -->
