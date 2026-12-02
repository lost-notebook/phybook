---
tags: [rule, law]
---

# Magnetic field of a dipole, such as Earth's

<!-- BEGIN GENERATED: facts -->
**Law**

```text
B_r = mu_0 * m * 2 * cos(theta) / (4 * pi * r**3)
B_theta = mu_0 * m * sin(theta) / (4 * pi * r**3)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `B_r` | part of the field pointing straight out from the centre | `T` |
| `B_theta` | part of the field along the surface in the direction of increasing theta | `T` |
| `mu_0` | permeability of empty space | `T*m/A` |
| `m` | size of the dipole moment | `A*m^2` |
| `theta` | angle from the end of the dipole axis that the moment points to (for Earth, near the geographic South Pole) | `rad` |
| `r` | distance from the centre | `m` |

- **Conditions:** `mu_0 > 0`; `m >= 0`; `r > 0`; `theta >= 0`; `theta <= pi`
- **Assumes:** the field comes from one dipole at the centre; outside the region where the field is made
- **Doesn't apply to:** local magnetic anomalies; the field far out in space
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Earth's magnetic field is roughly that of a **bar magnet at its centre**. This gives its two parts. Earth's dipole moment points roughly towards the geographic **South** Pole, which is where `theta = 0`. At the magnetic poles, the field points straight up or down and is **twice as strong** as at the magnetic equator, where it lies flat. It weakens with the **cube** of distance.

## Worked example

A made-up dipole with `m = 8.0 × 10²² A·m²`, close to Earth's, gives at the pole (`theta = 0`) on the surface: `B_r = 1.257 × 10⁻⁶ × 8.0 × 10²² × 2 × cos(0°) / (4π × (6.371 × 10⁶)³) = 6.2 × 10⁻⁵ T`.

## When it works

It is a good first picture of Earth's field, but the real field differs by about 10 % or more from place to place and changes slowly over time. It doesn't hold far out in space, where the solar wind squeezes the field. The source works it out from the dipole's potential. For Earth, the usual downward part is `Z = -B_r`, and the usual northward part is `H = -B_theta`, with `theta` measured as above.

## Common mistakes

- Measuring `theta` from the geomagnetic north pole, which flips the sign of `B_r`.
- Using geographic latitude instead of magnetic latitude.
- Forgetting that the field weakens with the cube of distance, not the square.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Geomagnetism](../geomagnetism.md)
- **Fields:** [Geophysics](../../../../fields/field_geophysics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Used to derive:** [Dip angle of Earth's magnetic field](../geomagnetic_inclination/geomagnetic_inclination.md)
- **Related:** [Magnetic field around a long wire](../../../electromagnetism/magnetism/wire_magnetic_field/wire_magnetic_field.md), [Magnetic dipole moment of a coil](../../../electromagnetism/magnetism/magnetic_dipole_moment/magnetic_dipole_moment.md)

## Sources

- <https://ocw.mit.edu/courses/12-201-essentials-of-geophysics-fall-2004/ch3pdf.pdf>: Field of a central dipole and its parts, and its strength at Earth's surface
<!-- END GENERATED: links -->
