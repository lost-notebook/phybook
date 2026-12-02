---
tags: [rule, derived]
---

# Magnetic field inside a toroid

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
B = mu_0 * N * I / (2 * pi * r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `B` | size of the magnetic field inside the toroid | `T` |
| `mu_0` | permeability of empty space | `T*m/A` |
| `N` | total number of turns | none |
| `I` | current in the wire | `A` |
| `r` | distance from the toroid's central axis | `m` |

- **Conditions:** `mu_0 > 0`; `N > 0`; `I >= 0`; `r > 0`
- **Assumes:** turns wound tightly and evenly; steady current; the point is inside the windings; field has the same strength all the way around a circle of radius r; nothing magnetic inside
- **Doesn't apply to:** points outside the toroid; loosely wound coils; coils with an iron core
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A **toroid** is a coil bent into a ring, like a doughnut. Its field stays inside the ring and goes around it in circles. Unlike a long solenoid, the field **gets weaker farther from the centre of the ring**, because the same turns are spread around a longer circle.

## Worked example

A made-up toroid has 500 turns carrying 1.5 A. At 0.10 m from its central axis, `B = 1.257 × 10⁻⁶ × 500 × 1.5 / (2π × 0.10) = 1.5 × 10⁻³ T`.

## When it works

Use it for points inside the windings of a tightly wound toroid with nothing magnetic inside. Outside the toroid, the field is almost zero. The source notes that a real winding also makes a small field outside the coil, which this formula ignores.

## Common mistakes

- Using it outside the toroid.
- Using turns per metre instead of the total number of turns.
- Treating the field as the same everywhere inside.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetism](../magnetism.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Maxwell's equations (integral form)](../../maxwells_equations/maxwell_equations/maxwell_equations.md)
- **Related:** [Magnetic field inside a long solenoid](../solenoid_magnetic_field/solenoid_magnetic_field.md), [Magnetic field around a long wire](../wire_magnetic_field/wire_magnetic_field.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/12-6-solenoids-and-toroids>: Field inside a toroid from Ampère's law, and almost no field outside
<!-- END GENERATED: links -->
