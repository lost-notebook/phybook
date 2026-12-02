---
tags: [rule, derived]
---

# Magnetic field inside a long solenoid

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
B = mu_0 * n * I
```

| Symbol | Meaning | Unit |
|---|---|---|
| `B` | size of the magnetic field inside the solenoid | `T` |
| `mu_0` | permeability of empty space | `T*m/A` |
| `n` | number of turns per metre of length | `1/m` |
| `I` | current in the wire | `A` |

- **Conditions:** `mu_0 > 0`; `n > 0`; `I >= 0`
- **Assumes:** solenoid much longer than its radius; turns wound tightly; steady current; field inside is uniform and along the axis; field outside is small enough to ignore; nothing magnetic inside, such as iron
- **Doesn't apply to:** points near the ends; short coils; coils with an iron core; the field outside the coil
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A **solenoid** is a long coil of wire. Inside it, the magnetic field is nearly uniform. Its strength depends only on the current and how tightly the coil is wound, **not on the coil's radius**. Ampère's law (one of Maxwell's equations) gives it: around a rectangle with one long side inside the coil, only that side adds to the total field.

## Worked example

A made-up coil has 1000 turns per metre and carries 2.0 A. The field inside is `B = 1.257 × 10⁻⁶ × 1000 × 2.0 = 2.5 × 10⁻³ T`.

## When it works

Use it near the middle of a long, tightly wound coil with nothing magnetic inside. Near the ends, the field is weaker, about half as strong at the very end. An iron core makes the field much stronger, so this formula no longer applies.

## Common mistakes

- Using the total number of turns instead of turns per metre.
- Using it near the ends or for a short coil.
- Using it with an iron core.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetism](../magnetism.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Maxwell's equations (integral form)](../../maxwells_equations/maxwell_equations/maxwell_equations.md)
- **Related:** [Magnetic field around a long wire](../wire_magnetic_field/wire_magnetic_field.md), [Inductance](../../induction/inductance/inductance.md), [Magnetic field inside a toroid](../toroid_magnetic_field/toroid_magnetic_field.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/12-6-solenoids-and-toroids>: Field inside a long solenoid, from the field on its axis and from Ampère's law
<!-- END GENERATED: links -->
