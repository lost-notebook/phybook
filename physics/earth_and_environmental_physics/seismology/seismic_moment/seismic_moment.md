---
tags: [rule, definition]
---

# Seismic moment of an earthquake

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
M_0 = mu * A * D
```

| Symbol | Meaning | Unit |
|---|---|---|
| `M_0` | seismic moment | `N*m` |
| `mu` | shear modulus of the rock at the fault | `Pa` |
| `A` | area of the fault that slipped | `m^2` |
| `D` | average slip across that area | `m` |

- **Conditions:** `mu > 0`; `A > 0`; `D >= 0`
- **Assumes:** the two sides of a flat fault slide past each other; D is averaged over the whole slipped area
- **Doesn't apply to:** explosions; sources that change volume
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The **seismic moment** is the best single measure of how big an earthquake is. It multiplies how stiff the rock is, how big an area slipped and how far it slipped. Unlike older magnitude scales, it **doesn't stop growing** for very large earthquakes.

## Worked example

A made-up fault slips by 1.0 m over an area of `1.0 × 10⁸ m²` (10 km by 10 km) in rock with `mu = 3.0 × 10¹⁰ Pa`. The moment is `M_0 = 3.0 × 10¹⁰ × 1.0 × 10⁸ × 1.0 = 3.0 × 10¹⁸ N·m`.

## When it works

Use it for earthquakes where rock slides along a fault. It doesn't describe explosions or sources that change volume. Its unit, N·m, is the same as torque's but it isn't an energy.

## Common mistakes

- Treating the seismic moment as the energy released.
- Using the largest slip instead of the average slip.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Seismology](../seismology.md)
- **Fields:** [Geophysics](../../../../fields/field_geophysics.md)
- **Related:** [Hooke's law for shear](../../../materials_and_solid_mechanics/elasticity/shear_modulus/shear_modulus.md)

## Sources

- <https://ocw.mit.edu/courses/12-510-introduction-to-seismology-spring-2010/4aeee2b71cad08895e223d5b894464d6_lec19.pdf>: Scalar seismic moment from shear modulus, average slip and fault area
- <https://ocw.mit.edu/courses/12-510-introduction-to-seismology-spring-2010/4257bb07282512242970dfa6e98be218_lec18.pdf>: The unit of seismic moment, N·m
<!-- END GENERATED: links -->
