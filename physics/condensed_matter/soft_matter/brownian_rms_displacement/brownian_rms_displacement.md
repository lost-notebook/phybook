---
tags: [rule, law]
---

# Spread of a randomly moving particle

<!-- BEGIN GENERATED: facts -->
**Law**

```text
x_rms = sqrt(2 * D * t)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x_rms` | typical (root-mean-square) distance moved along one direction | `m` |
| `D` | diffusion coefficient | `m^2/s` |
| `t` | time | `s` |

- **Conditions:** `D > 0`; `t >= 0`
- **Assumes:** random thermal motion; D stays the same; distance measured along one direction
- **Doesn't apply to:** particles carried by a flow
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A particle pushed around by molecules wanders randomly. It doesn't move steadily away; the typical distance grows with the **square root of time**. Spreading twice as far takes four times as long.

## Worked example

A made-up particle with `D = 2.0 × 10⁻¹³ m²/s` wanders for 100 s. It typically moves `x_rms = √(2 × 2.0 × 10⁻¹³ × 100) = 6.3 × 10⁻⁶ m` along one direction.

## When it works

Use it for random motion with no steady push or flow. Along one direction the factor is 2; in three dimensions, the squared distance is three times as large.

## Common mistakes

- Expecting the distance to grow in proportion to time.
- Mixing up the one-direction and three-dimension versions.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Soft matter](../soft_matter.md)
- **Also in:** [Statistical mechanics](../../../statistical_mechanics/statistical_mechanics.md)
- **Fields:** [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md), [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md)
- **Related:** [Fick's first law](../../../materials_and_solid_mechanics/diffusion/fick_first_law/fick_first_law.md), [Diffusion of a small sphere in a liquid (Stokes–Einstein)](../stokes_einstein_diffusion/stokes_einstein_diffusion.md), [Size of a flexible polymer chain](../freely_jointed_chain_size/freely_jointed_chain_size.md)

## Sources

- <https://openstax.org/books/college-physics-2e/pages/12-7-molecular-transport-phenomena-diffusion-osmosis-and-related-processes>: Typical distance a molecule spreads in a time t
- <https://www.feynmanlectures.caltech.edu/I_41.html>: Mean square distance of a particle in three dimensions grows in proportion to time
<!-- END GENERATED: links -->
