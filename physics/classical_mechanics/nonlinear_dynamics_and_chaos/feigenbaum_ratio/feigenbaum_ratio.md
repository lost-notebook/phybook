---
tags: [rule, definition]
---

# Feigenbaum ratio of period doublings

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
delta_n = (mu_n1 - mu_n) / (mu_n2 - mu_n1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `delta_n` | ratio of the gaps between period doublings | none |
| `mu_n` | control parameter at one period doubling | none |
| `mu_n1` | control parameter at the next period doubling | none |
| `mu_n2` | control parameter at the one after that | none |

- **Conditions:** `mu_n < mu_n1`; `mu_n1 < mu_n2`
- **Assumes:** a map with a single smooth hump, such as the logistic map; the hump is rounded like a parabola at its top
- **Doesn't apply to:** maps whose hump isn't shaped like a parabola
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As the control parameter grows, the logistic map's cycle doubles from 1 value to 2, then 4, then 8. Each doubling comes sooner than the last. The ratio of one gap to the next tends to **about 4.669**, the same for every map with a single rounded hump. This number is called **Feigenbaum's constant**. It was first found from numerical calculations.

## Worked example

With doublings at made-up values of `mu = 0.500`, `0.700` and `0.743`, not taken from any real map, the ratio is `delta_n = (0.700 − 0.500) / (0.743 − 0.700) = 4.65`.

## When it works

The ratio gets close to 4.669 only after several doublings. The first few ratios are a little different. Maps whose hump isn't rounded like a parabola give a different number.

## Common mistakes

- Expecting the first doublings to give exactly 4.669.
- Using it for a map whose hump isn't rounded like a parabola.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nonlinear dynamics and chaos](../nonlinear_dynamics_and_chaos.md)
- **Fields:** [Chaos Theory](../../../../fields/field_chaos_theory.md)
- **Related:** [Logistic map](../logistic_map/logistic_map.md)

## Sources

- <https://ocw.mit.edu/courses/12-006j-nonlinear-dynamics-chaos-fall-2022/mit12_006jf22_lec25-27.pdf>: Ratio of the gaps between period doublings, which tends to the same number for every such map
<!-- END GENERATED: links -->
