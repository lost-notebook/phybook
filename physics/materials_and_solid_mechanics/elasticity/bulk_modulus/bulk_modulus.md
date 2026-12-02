---
tags: [rule, experimental]
---

# Bulk modulus

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
dp = -K * dV / V_0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dp` | change in pressure on all sides | `Pa` |
| `K` | bulk modulus of the material | `Pa` |
| `dV` | change in volume | `m^3` |
| `V_0` | starting volume | `m^3` |

- **Conditions:** `K > 0`; `V_0 > 0`
- **Assumes:** equal pressure on all sides; small change in volume; the material springs back when the pressure is removed
- **Doesn't apply to:** large changes in volume; pressure that isn't equal on all sides
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The **bulk modulus** says how hard it is to squeeze a material into a smaller volume. Pressing equally on all sides shrinks it a little; the minus sign means more pressure gives less volume. Water and rock have large bulk moduli, so they barely shrink. Gases have small ones.

## Worked example

A made-up liquid has `K = 2.2 × 10⁹ Pa`. To shrink it by 0.1 %, so `dV / V_0 = −1.0 × 10⁻³`, the pressure must rise by `dp = −2.2 × 10⁹ × (−1.0 × 10⁻³) = 2.2 × 10⁶ Pa`.

## When it works

Use it for small, springy changes in volume under equal pressure on all sides. `K` is measured for each material and changes with temperature and pressure. For large squeezes, `K` itself changes.

## Common mistakes

- Forgetting the minus sign.
- Using the change in volume instead of the fractional change.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Elasticity](../elasticity.md)
- **Also in:** [Earth and environmental physics](../../../earth_and_environmental_physics/earth_and_environmental_physics.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md), [Geophysics](../../../../fields/field_geophysics.md), [Acoustics](../../../../fields/field_acoustics.md)
- **Related:** [Hooke's law for materials](../youngs_modulus/youngs_modulus.md), [Hooke's law for shear](../shear_modulus/shear_modulus.md), [Speed of P waves (seismic pressure waves)](../../../earth_and_environmental_physics/seismology/p_wave_speed/p_wave_speed.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-3-stress-strain-and-elastic-modulus>: Bulk modulus as pressure change divided by the fractional change in volume
<!-- END GENERATED: links -->
