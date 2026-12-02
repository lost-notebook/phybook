---
tags: [rule, experimental]
---

# Hooke's law for shear

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
tau = G * gam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau` | shear stress | `Pa` |
| `G` | measured shear modulus | `Pa` |
| `gam` | shear strain, as an angle | `rad` |

- **Conditions:** `G > 0`
- **Assumes:** small shear strain, within the linear elastic range
- **Doesn't apply to:** after yielding
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Shear changes a material's shape by sliding its layers past each other. The shear modulus measures how hard that is.

## Worked example

Steel with `G = 8.0 × 10¹⁰ Pa` has a shear strain of 0.0010 rad (made-up strain). Its shear stress is `8.0 × 10¹⁰ × 0.0010 = 8.0 × 10⁷ Pa`.

## When it works

Use it before the material yields. In a material with the same properties in every direction, `G = E / (2(1 + ν))`.

## Common mistakes

- Using Young's modulus instead of the shear modulus.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Elasticity](../elasticity.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Used to derive:** [Twisting a round shaft](../../torsion/shaft_torsion/shaft_torsion.md)
- **Related:** [Hooke's law for materials](../youngs_modulus/youngs_modulus.md), [Speed of P waves (seismic pressure waves)](../../../earth_and_environmental_physics/seismology/p_wave_speed/p_wave_speed.md), [Speed of S waves (seismic shear waves)](../../../earth_and_environmental_physics/seismology/s_wave_speed/s_wave_speed.md), [Seismic moment of an earthquake](../../../earth_and_environmental_physics/seismology/seismic_moment/seismic_moment.md), [Bulk modulus](../bulk_modulus/bulk_modulus.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/torsion.pdf>: Shear stress and shear strain
<!-- END GENERATED: links -->
