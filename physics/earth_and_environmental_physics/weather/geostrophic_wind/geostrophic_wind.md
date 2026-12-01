---
tags: [rule, derived]
---

# Geostrophic wind

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_g = G_p / (rho * abs(f_c))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_g` | wind speed | `m/s` |
| `G_p` | size of the horizontal pressure gradient | `Pa/m` |
| `rho` | air density | `kg/m^3` |
| `f_c` | Coriolis parameter | `rad/s` |

- **Conditions:** `G_p >= 0`; `rho > 0`; `f_c != 0`
- **Assumes:** large, steady and almost straight wind; high enough above the ground to ignore friction; away from the equator; pressure gradient balances the Coriolis effect
- **Doesn't apply to:** near the equator; close to the ground; tightly curved winds
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Higher up, large winds often blow **along lines of equal pressure**, not straight from high to low pressure. This is because the pressure gradient balances the Coriolis effect. Closer lines of equal pressure mean stronger winds.

## Worked example

Pressure changes by 100 Pa over 100 km, so `G_p = 0.0010` Pa/m. With a density of 1.0 kg/m³ and `f_c = 1.0 × 10⁻⁴ rad/s`, the wind speed is `0.0010 / (1.0 × 1.0 × 10⁻⁴) = 10 m/s` (made-up values).

## When it works

It doesn't work near the equator, close to the ground or around small, tightly curved weather systems. Friction near the ground makes air cross toward lower pressure.

## Common mistakes

- Using it near the equator, where the formula gives unrealistic results.
- Expecting wind at the ground to follow it exactly.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Weather](../weather.md)
- **Fields:** [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md)
- **Builds on:** [Coriolis acceleration](../coriolis_parameter/coriolis_parameter.md)

## Sources

- <https://ocw.mit.edu/courses/12-800-fluid-dynamics-of-the-atmosphere-and-ocean-fall-2004/63da77dcb61a8b0ece8f3d028f81bc53_lecture16.pdf>: Geostrophic balance
<!-- END GENERATED: links -->
