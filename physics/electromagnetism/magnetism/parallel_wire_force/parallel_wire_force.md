---
tags: [rule, derived]
---

# Force between two parallel wires

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F / l = mu_0 * I_1 * I_2 / (2 * pi * r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | size of the force on a length of one wire | `N` |
| `l` | that length of wire | `m` |
| `mu_0` | permeability of empty space | `T*m/A` |
| `I_1` | current in the first wire | `A` |
| `I_2` | current in the second wire | `A` |
| `r` | distance between the wires | `m` |

- **Conditions:** `l > 0`; `r > 0`; `mu_0 > 0`; `I_1 >= 0`; `I_2 >= 0`
- **Assumes:** long, straight, parallel wires; thin wires, far apart compared with their thickness; steady currents; no magnetic material nearby; wires carry no overall electric charge
- **Doesn't apply to:** short wires; wires that aren't parallel; wires about as thick as the gap between them
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Each wire makes a magnetic field, and the other wire's current feels a force in it. The two forces are equal and opposite. Currents in the **same direction attract**, and currents in **opposite directions repel**. The formula gives the size of the force for each metre of wire.

## Worked example

Two made-up wires 0.010 m apart each carry 10 A. The force on each metre is `F / l = 1.257 × 10⁻⁶ × 10 × 10 / (2π × 0.010) = 2.0 × 10⁻³ N/m`.

## When it works

Use it for long, straight, parallel wires that are thin compared with the gap. It gives only the size of the force; check the current directions to see whether it attracts or repels.

## Common mistakes

- Forgetting to multiply by the length to get the total force.
- Using it for short wires or wires at an angle.
- Getting the direction backwards: same-direction currents attract.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetism](../magnetism.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Magnetic field around a long wire](../wire_magnetic_field/wire_magnetic_field.md), [Magnetic force on a wire](../magnetic_force_on_wire/magnetic_force_on_wire.md)
- **Related:** [Coulomb's law](../../electrostatics/coulombs_law/coulombs_law.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/12-3-magnetic-force-between-two-parallel-currents>: Force per length between two long parallel currents, and when it attracts or repels
<!-- END GENERATED: links -->
