---
tags: [rule, experimental]
---

# Hooke's law for a spring

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
F = -k * x
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | force from the spring | `N` |
| `k` | spring constant | `N/m` |
| `x` | stretch from its natural length, negative when compressed | `m` |

- **Conditions:** `k > 0`
- **Assumes:** small enough stretch or compression for the force to stay proportional; spring mass is small enough to ignore
- **Doesn't apply to:** stretching beyond the linear range
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A spring pushes or pulls back toward its natural length. In its linear range, stretching it twice as far doubles the force. The minus sign shows that the force acts opposite to the stretch.

## Worked example

A spring with `k = 200 N/m` is stretched by 0.050 m (made-up values). Its force is `−200 × 0.050 = −10 N`, so it pulls back with 10 N.

## When it works

Use it while force is proportional to stretch. A spring stretched too far may stay bent out of shape or break. Some springs, such as rubber bands, don't follow this rule closely.

## Common mistakes

- Measuring `x` from somewhere other than the natural length.
- Dropping the minus sign when direction matters.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Forces](../forces.md)
- **Also in:** [Materials and solid mechanics](../../../materials_and_solid_mechanics/materials_and_solid_mechanics.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Used to derive:** [Period of a mass on a spring](../../oscillations/spring_oscillator_period/spring_oscillator_period.md)
- **Related:** [Energy stored in a spring](../../energy/spring_potential_energy/spring_potential_energy.md), [Two equal masses joined by springs](../../oscillations/coupled_oscillators/coupled_oscillators.md), [Spring constant of a flexible polymer chain](../../../condensed_matter/soft_matter/entropic_spring_constant/entropic_spring_constant.md), [Hooke's law for materials](../../../materials_and_solid_mechanics/elasticity/youngs_modulus/youngs_modulus.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-6-common-forces>: The spring force (Hooke's law)
<!-- END GENERATED: links -->
