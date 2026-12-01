---
tags: [rule, definition]
---

# Log-mean temperature difference

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
dT_lm = (dT_1 - dT_2) / log(dT_1 / dT_2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dT_lm` | log-mean temperature difference | `K` |
| `dT_1` | temperature difference between the fluids at one end | `K` |
| `dT_2` | temperature difference between the fluids at the other end | `K` |

- **Conditions:** `dT_1 > 0`; `dT_2 > 0`; `dT_1 != dT_2`
- **Assumes:** the two end differences are positive and not equal
- **Doesn't apply to:** equal end differences
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a heat exchanger, the temperature difference between the two fluids changes along its length. This gives the right average for the heat exchanger rule. Here, `log` means the **natural logarithm** (ln).

## Worked example

The fluids are 40 K apart at one end and 20 K apart at the other (made-up values). The log-mean difference is `(40 − 20) / ln(40 / 20) ≈ 29 K`.

## When it works

Both differences must be positive. If they're equal, just use that value, because this formula would divide zero by zero. Use the differences at each **end of the exchanger**, not each fluid's own change in temperature.

## Common mistakes

- Using a simple average when the end differences are very different.
- Using how much each fluid's own temperature changes.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Convection](../convection.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Related:** [Heat exchanger](../heat_exchanger_rate/heat_exchanger_rate.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node131.html>: Heat exchangers and the log-mean temperature difference
<!-- END GENERATED: links -->
