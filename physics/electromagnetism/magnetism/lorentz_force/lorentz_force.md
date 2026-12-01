---
tags: [rule, law]
---

# Lorentz force

<!-- BEGIN GENERATED: facts -->
**Law**

```text
F = q * (E + v x B)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | force vector on the charge | `N` |
| `q` | charge | `C` |
| `E` | electric field vector | `V/m` |
| `v` | velocity vector | `m/s` |
| `B` | magnetic field vector | `T` |

- **Assumes:** point charge; energy lost as radiation can be ignored
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the total electric and magnetic force on a charge. The magnetic part is at right angles to both the velocity and the magnetic field, so it changes a charge's direction but does **no work** on it.

## Worked example

A charge of 1.0 µC moves at 100 m/s in the x direction, through a 0.50 T magnetic field in the y direction, with no electric field. The force is `1.0 × 10⁻⁶ × 100 × 0.50 = 5.0 × 10⁻⁵ N` in the z direction (made-up values).

## When it works

Use vectors and the right-hand rule. A negative charge feels the opposite force. The force itself also works at high speeds, but the motion then needs special relativity.

## Common mistakes

- Pointing the magnetic force along the magnetic field.
- Forgetting to reverse the direction for a negative charge.
- Saying the magnetic force alone speeds up a charge.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetism](../magnetism.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Describes the same effect as:** [Size of the magnetic force on a charge](../magnetic_force_on_charge/magnetic_force_on_charge.md)
- **Related:** [Electric field](../../electrostatics/electric_field/electric_field.md), [Maxwell's equations (integral form)](../../maxwells_equations/maxwell_equations/maxwell_equations.md), [Circular motion in a magnetic field](../../../plasma_physics/charged_particle_motion/cyclotron_motion/cyclotron_motion.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/11-2-magnetic-fields-and-lines>: Magnetic force on a moving charge
- <https://openstax.org/books/university-physics-volume-2/pages/16-1-maxwells-equations-and-electromagnetic-waves>: The Lorentz force with electric and magnetic fields
<!-- END GENERATED: links -->
