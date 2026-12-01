---
tags: [rule, derived]
---

# Circular motion in a magnetic field

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
omega_c = q * B / m
r_c = m * v / (q * B)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `omega_c` | size of the angular frequency | `rad/s` |
| `q` | size of the charge | `C` |
| `B` | size of the magnetic field | `T` |
| `m` | particle mass | `kg` |
| `r_c` | radius of the circle (gyroradius) | `m` |
| `v` | speed at right angles to the field | `m/s` |

- **Conditions:** `q > 0`; `B > 0`; `m > 0`; `v > 0`
- **Assumes:** uniform, steady magnetic field; no electric field or collisions; speed much lower than the speed of light
- **Doesn't apply to:** speeds close to the speed of light; strong electric fields or collisions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A magnetic field can make a charge move in a circle. Faster charges make larger circles, but at low speeds **the angular frequency stays the same**. Movement along the field continues as well, making the full path a spiral. Lean balances magnetic and centripetal forces.

## Worked example

An electron moves at `1.0 × 10⁶ m/s` at right angles to a 0.010 T field. Its radius is `9.109 × 10⁻³¹ × 1.0 × 10⁶ / (1.602 × 10⁻¹⁹ × 0.010) ≈ 5.7 × 10⁻⁴ m` (made-up values).

## When it works

Use only the speed at right angles to the field. Positive and negative charges circle in opposite directions. Near the speed of light, use relativity.

## Common mistakes

- Using total speed when some motion is along the field.
- Thinking the magnetic field increases the particle's speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Charged-particle motion](../charged_particle_motion.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Size of the magnetic force on a charge](../../../electromagnetism/magnetism/magnetic_force_on_charge/magnetic_force_on_charge.md), [Centripetal force](../../../classical_mechanics/dynamics/centripetal_force/centripetal_force.md), [Speed of a point on a spinning object](../../../classical_mechanics/rotational_motion/tangential_speed/tangential_speed.md)
- **Related:** [Lorentz force](../../../electromagnetism/magnetism/lorentz_force/lorentz_force.md), [Drift across electric and magnetic fields](../exb_drift_speed/exb_drift_speed.md)

## Sources

- <https://descanso.jpl.nasa.gov/SciTechBook/series1/Goebel_03_Chap3_plasphys.pdf>: Cyclotron frequency and Larmor radius
- <https://openstax.org/books/university-physics-volume-2/pages/11-2-magnetic-fields-and-lines>: Magnetic force on moving charges
<!-- END GENERATED: links -->
