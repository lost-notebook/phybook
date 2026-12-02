---
tags: [rule, law]
---

# Speed of S waves (seismic shear waves)

<!-- BEGIN GENERATED: facts -->
**Law**

```text
v_S = sqrt(mu / rho)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_S` | speed of S waves | `m/s` |
| `mu` | shear modulus | `Pa` |
| `rho` | density | `kg/m^3` |

- **Conditions:** `mu >= 0`; `rho > 0`
- **Assumes:** material behaves the same in every direction; springy (elastic) material; small vibrations
- **Doesn't apply to:** materials that behave differently in different directions; large deformations
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

**S waves** shake the rock from side to side, across their direction of travel. They are slower than P waves, so they arrive second. Liquids can't be sheared, so **S waves can't pass through liquid**. That is how we know Earth's outer core is liquid.

## Worked example

Made-up rock has `mu = 3.0 × 10¹⁰ Pa` and a density of 2700 kg/m³. Then `v_S = √(3.0 × 10¹⁰ / 2700) = 3.3 × 10³ m/s`.

## When it works

Same limits as the P-wave speed. In a liquid, the speed is 0, so no S wave travels.

## Common mistakes

- Expecting S waves to cross a liquid.
- Using the bulk modulus instead of the shear modulus.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Seismology](../seismology.md)
- **Fields:** [Geophysics](../../../../fields/field_geophysics.md), [Wave Physics](../../../../fields/field_wave_physics.md)
- **Related:** [Speed of P waves (seismic pressure waves)](../p_wave_speed/p_wave_speed.md), [Hooke's law for shear](../../../materials_and_solid_mechanics/elasticity/shear_modulus/shear_modulus.md), [Wave speed, frequency and wavelength](../../../waves_and_acoustics/wave_motion/wave_speed/wave_speed.md)

## Sources

- <https://ocw.mit.edu/courses/12-510-introduction-to-seismology-spring-2010/d77d74b5471755994a9dae8a19eddba0_lec1.pdf>: S-wave speed from the shear modulus and density
- <https://ocw.mit.edu/courses/12-201-essentials-of-geophysics-fall-2004/ch4.pdf>: P and S wave speeds derived from the elastic wave equation
<!-- END GENERATED: links -->
