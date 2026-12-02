---
tags: [rule, derived]
---

# Magnetic field around a long wire

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
B = mu_0 * I / (2 * pi * r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `B` | size of the magnetic field | `T` |
| `mu_0` | permeability of empty space | `T*m/A` |
| `I` | current in the wire | `A` |
| `r` | distance from the centre of the wire | `m` |

- **Conditions:** `mu_0 > 0`; `I >= 0`; `r > 0`
- **Assumes:** long, straight wire; steady current; outside the wire; the field has the same strength all the way around the wire; no magnetic material nearby
- **Doesn't apply to:** inside the wire; short wires or near their ends
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The magnetic field forms circles around a wire. It gets weaker in proportion to distance. Lean uses the Ampère–Maxwell law for steady current. Here, `μ₀ ≈ 1.26 × 10⁻⁶ T·m/A`.

## Worked example

At 0.010 m from a wire carrying 5.0 A, the field is `1.26 × 10⁻⁶ × 5.0 / (2π × 0.010) ≈ 1.0 × 10⁻⁴ T` (made-up values).

## When it works

Use it when the wire is much longer than the distance `r`, and you're outside the wire and away from its ends.

## Common mistakes

- Measuring from the wire's surface instead of its centre.
- Using it inside the wire.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetism](../magnetism.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Maxwell's equations (integral form)](../../maxwells_equations/maxwell_equations/maxwell_equations.md)
- **Used to derive:** [Force between two parallel wires](../parallel_wire_force/parallel_wire_force.md)
- **Related:** [Magnetic field in a simple material](../../../condensed_matter/magnetic_materials/magnetic_susceptibility/magnetic_susceptibility.md), [Magnetic field of a dipole, such as Earth's](../../../earth_and_environmental_physics/geomagnetism/geomagnetic_dipole_field/geomagnetic_dipole_field.md), [Magnetic field inside a long solenoid](../solenoid_magnetic_field/solenoid_magnetic_field.md), [Magnetic field inside a toroid](../toroid_magnetic_field/toroid_magnetic_field.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/12-2-magnetic-field-due-to-a-thin-straight-wire>: Magnetic field of a long straight wire
- <https://openstax.org/books/university-physics-volume-2/pages/12-5-amperes-law>: Finding a wire's field with Ampère's law
<!-- END GENERATED: links -->
