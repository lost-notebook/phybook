---
tags: [rule, definition]
---

# Fractal dimension from box counting

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
N = C_0 * eps**(-D)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `N` | number of boxes needed to cover the shape | none |
| `C_0` | number that doesn't depend on the box size | none |
| `eps` | box size, as a fraction of the shape's whole size | none |
| `D` | fractal dimension | none |

- **Conditions:** `N > 0`; `C_0 > 0`; `eps > 0`; `eps < 1`
- **Assumes:** very small boxes; the shape looks similar at every scale
- **Doesn't apply to:** box sizes close to the size of the whole shape
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Cover a shape with tiny boxes. For a line, halving the box size doubles the number of boxes, so `D = 1`. For a flat area it gives four times as many, so `D = 2`. Shapes made by chaotic systems often give a **dimension that isn't a whole number**. For example, the Cantor set has `D = ln 2 / ln 3`.

## Worked example

The Cantor set keeps 2 pieces each time the size shrinks by 3, so `D = ln 2 / ln 3 = 0.63`.

## When it works

It only holds as the boxes get very small. With large boxes, `N` doesn't follow this pattern well. Real objects and computer pictures look similar only over a limited range of scales.

## Common mistakes

- Working out `D` from boxes that are too large.
- Expecting a whole number for shapes made by chaos.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nonlinear dynamics and chaos](../nonlinear_dynamics_and_chaos.md)
- **Fields:** [Chaos Theory](../../../../fields/field_chaos_theory.md)
- **Related:** [Lorenz equations](../lorenz_equations/lorenz_equations.md)

## Sources

- <https://ocw.mit.edu/courses/12-006j-nonlinear-dynamics-chaos-fall-2022/mit12_006jf22_lec23.pdf>: Fractal dimension from how the number of covering boxes grows as they shrink, with the Cantor set as an example
<!-- END GENERATED: links -->
