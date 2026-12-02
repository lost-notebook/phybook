---
tags: [rule, law]
---

# Speed of P waves (seismic pressure waves)

<!-- BEGIN GENERATED: facts -->
**Law**

```text
v_P = sqrt((K + 4/3 * mu) / rho)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_P` | speed of P waves | `m/s` |
| `K` | bulk modulus | `Pa` |
| `mu` | shear modulus | `Pa` |
| `rho` | density | `kg/m^3` |

- **Conditions:** `K > 0`; `mu >= 0`; `rho > 0`
- **Assumes:** material behaves the same in every direction; springy (elastic) material; small vibrations; material roughly the same across one wavelength
- **Doesn't apply to:** materials that behave differently in different directions; large deformations; materials that soak up a lot of the wave's energy
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Earthquakes send out two main kinds of wave through rock. **P waves** squeeze and stretch the rock along their direction of travel, like sound. They are the **fastest**, so they arrive first. Their speed depends on how stiff the rock is and how dense it is. In a liquid, where the shear modulus is 0, it becomes the speed of sound.

## Worked example

Made-up rock has `K = 5.0 × 10¹⁰ Pa`, `mu = 3.0 × 10¹⁰ Pa` and a density of 2700 kg/m³. Then `v_P = √((5.0 × 10¹⁰ + 4/3 × 3.0 × 10¹⁰) / 2700) = 5.8 × 10³ m/s`.

## When it works

It comes from the equations of motion for a springy solid, which aren't in the library yet. It doesn't hold for materials that behave differently in different directions or that soak up a lot of the wave's energy.

## Common mistakes

- Leaving out the 4/3 times the shear modulus.
- Using it for materials that are stiffer in one direction.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Seismology](../seismology.md)
- **Fields:** [Geophysics](../../../../fields/field_geophysics.md), [Wave Physics](../../../../fields/field_wave_physics.md)
- **Related:** [Bulk modulus](../../../materials_and_solid_mechanics/elasticity/bulk_modulus/bulk_modulus.md), [Hooke's law for shear](../../../materials_and_solid_mechanics/elasticity/shear_modulus/shear_modulus.md), [Wave speed, frequency and wavelength](../../../waves_and_acoustics/wave_motion/wave_speed/wave_speed.md), [Speed of S waves (seismic shear waves)](../s_wave_speed/s_wave_speed.md)

## Sources

- <https://ocw.mit.edu/courses/12-510-introduction-to-seismology-spring-2010/d77d74b5471755994a9dae8a19eddba0_lec1.pdf>: P-wave speed from the bulk and shear moduli and density
- <https://ocw.mit.edu/courses/12-201-essentials-of-geophysics-fall-2004/ch4.pdf>: P and S wave speeds derived from the elastic wave equation
<!-- END GENERATED: links -->
