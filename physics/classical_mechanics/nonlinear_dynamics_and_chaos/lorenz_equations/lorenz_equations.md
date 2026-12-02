---
tags: [rule, law]
---

# Lorenz equations

<!-- BEGIN GENERATED: facts -->
**Law**

```text
dX_dt = -P * X + P * Y
dY_dt = -Y + r * X - X * Z
dZ_dt = -b * Z + X * Y
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dX_dt` | rate of change of X | none |
| `dY_dt` | rate of change of Y | none |
| `dZ_dt` | rate of change of Z | none |
| `X` | strength of the convection rolls | none |
| `Y` | temperature difference between rising and falling fluid | none |
| `Z` | change in the temperature profile from top to bottom | none |
| `P` | Prandtl number | none |
| `r` | heating strength, compared with the strength needed to start convection | none |
| `b` | number set by the shape of the convection cells | none |

- **Conditions:** `P > 0`; `b > 0`; `r >= 0`
- **Assumes:** a layer of fluid heated from below; only three patterns of motion and temperature are kept; time is scaled so it has no unit
- **Doesn't apply to:** real weather forecasts; fluids not heated from below
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Lorenz built these three equations as a very simple model of a fluid heated from below, like air over warm ground. Even so, for strong heating they behave **chaotically**: the motion never repeats and is very sensitive to where it starts. They became the classic example of chaos in a continuous system. The source builds them from the full equations for a fluid heated from below, keeping only three patterns.

## Worked example

With `X = Y = Z = 1`, `P = 10`, `r = 28` and `b = 8/3` (made-up values), the rates are `dX_dt = −10 × 1 + 10 × 1 = 0` and `dY_dt = −1 + 28 × 1 − 1 × 1 = 26`.

## When it works

It's a very rough model of convection. It keeps only three patterns of motion, so it doesn't predict real weather. It's used to study how chaos works. All quantities are scaled so they have no units.

## Common mistakes

- Treating it as a weather forecast model.
- Expecting the same behaviour for every value of `r`: below the start of convection, it settles to rest.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nonlinear dynamics and chaos](../nonlinear_dynamics_and_chaos.md)
- **Fields:** [Chaos Theory](../../../../fields/field_chaos_theory.md), [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md)
- **Related:** [Logistic map](../logistic_map/logistic_map.md), [Fractal dimension from box counting](../fractal_dimension/fractal_dimension.md)

## Sources

- <https://ocw.mit.edu/courses/12-006j-nonlinear-dynamics-chaos-fall-2022/mit12_006jf22_lec20-21.pdf>: The Lorenz model of convection, its three equations and the factor b
<!-- END GENERATED: links -->
