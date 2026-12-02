---
tags: [rule, law]
---

# Size of the magnetic force on a charge

<!-- BEGIN GENERATED: facts -->
**Law**

```text
F = q * v * B * sin(theta)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | size of the magnetic force | `N` |
| `q` | size of the charge | `C` |
| `v` | speed | `m/s` |
| `B` | size of the magnetic field | `T` |
| `theta` | angle between the velocity and the magnetic field | `rad` |

- **Conditions:** `q >= 0`; `v >= 0`; `B >= 0`; `theta >= 0`; `theta <= pi`
- **Assumes:** point charge; only the magnetic force is included
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the **size** of the magnetic part of the Lorentz force. It's zero when the charge is still or moves along the field, and largest when the charge moves at right angles to the field.

## Worked example

A charge of 1.0 µC moves at 100 m/s, at right angles to a 0.50 T field (made-up values). The force is `1.0 × 10⁻⁶ × 100 × 0.50 × sin 90° = 5.0 × 10⁻⁵ N`.

## When it works

Use the right-hand rule to find the direction. If there's also an electric field, use the full Lorentz force.

## Common mistakes

- Adding this to the full Lorentz force, which already includes it.
- Using the angle between the force and the field, which is always 90°.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetism](../magnetism.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Used to derive:** [Hall voltage](../../../condensed_matter/semiconductors/hall_voltage/hall_voltage.md), [Voltage across a moving rod](../../induction/motional_emf/motional_emf.md), [Magnetic force on a wire](../magnetic_force_on_wire/magnetic_force_on_wire.md), [Circular motion in a magnetic field](../../../plasma_physics/charged_particle_motion/cyclotron_motion/cyclotron_motion.md), [Drift across electric and magnetic fields](../../../plasma_physics/charged_particle_motion/exb_drift_speed/exb_drift_speed.md)
- **Describes the same effect as:** [Lorentz force](../lorentz_force/lorentz_force.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/11-2-magnetic-fields-and-lines>: Size of the magnetic force on a moving charge
<!-- END GENERATED: links -->
