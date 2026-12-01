---
tags: [rule, experimental]
---

# Gaussian pollution plume without ground reflection

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
c = (Q / (2 * pi * s_y * s_z * u)) * exp(-y**2 / (2 * s_y**2)) * exp(-(z - H)**2 / (2 * s_z**2))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `c` | average pollution concentration | `kg/m^3` |
| `Q` | amount of pollution released each second | `kg/s` |
| `s_y` | sideways spread at this distance downwind | `m` |
| `s_z` | vertical spread at this distance downwind | `m` |
| `u` | average wind speed | `m/s` |
| `y` | sideways distance from the plume's centre | `m` |
| `z` | height above the ground | `m` |
| `H` | effective release height | `m` |

- **Conditions:** `Q >= 0`; `s_y > 0`; `s_z > 0`; `u > 0`
- **Assumes:** steady release and average wind; pollution stays in the air and doesn't react; measured spread values match the distance, ground and weather; reflection from the ground can be ignored
- **Doesn't apply to:** ground-level concentrations when reflection matters; buildings, hills or very light winds; health, safety or emergency decisions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Pollution spreads sideways and up or down as wind carries it away. This gives an **average pattern**, not the concentration at one moment. The spread values depend on distance, weather and the ground.

## Worked example

Along the plume's centre, where `y = 0` and `z = H`, with `Q = 0.010 kg/s`, `s_y = 50 m`, `s_z = 20 m` and `u = 5.0 m/s`, the concentration is `0.010 / (2π × 50 × 20 × 5.0) ≈ 3.2 × 10⁻⁷ kg/m³` (made-up values).

## When it works

This version **doesn't include pollution reflecting from the ground**. That can greatly increase concentrations there, so another model is needed. Buildings, hills, very light winds and changing weather also cause problems. **Never use it to decide whether air is safe or plan for an emergency.**

## Common mistakes

- Using it near the ground when reflection matters.
- Using one pair of spread values at every distance.
- Using it for health or emergency decisions.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Pollution](../pollution.md)
- **Fields:** [Environmental Physics](../../../../fields/field_environmental_physics.md)
- **Related:** [Fick's second law](../../../materials_and_solid_mechanics/diffusion/fick_second_law/fick_second_law.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19730011931/downloads/19730011931.pdf>: Equation 2 on page 8: a Gaussian plume formula and its limits
<!-- END GENERATED: links -->
