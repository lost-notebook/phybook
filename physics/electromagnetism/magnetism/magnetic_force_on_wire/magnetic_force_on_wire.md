---
tags: [rule, derived]
---

# Magnetic force on a wire

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F = i * L * B * sin(theta)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | size of the magnetic force | `N` |
| `i` | current | `A` |
| `L` | length of wire in the field | `m` |
| `B` | size of the magnetic field | `T` |
| `theta` | angle between the current and the magnetic field | `rad` |

- **Conditions:** `i >= 0`; `L > 0`; `B >= 0`; `theta >= 0`; `theta <= pi`
- **Assumes:** straight wire; uniform magnetic field; steady current
- **Doesn't apply to:** curved wires or uneven fields, unless split into short pieces
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A magnetic field pushes on the moving charges in a wire, which pushes on the wire. **This is what makes electric motors turn.** Lean adds up the forces on all the moving charges, treating them as moving at the same average speed.

## Worked example

A 0.10 m wire carries 5.0 A at right angles to a 0.20 T field (made-up values). The force is `5.0 × 0.10 × 0.20 × sin 90° = 0.10 N`.

## When it works

Use only the length of wire **inside the field**. If the field changes or the wire curves, add up the force on many short pieces, taking direction into account.

## Common mistakes

- Using the wire's full length when only part is in the field.
- Adding the forces on the charges again.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetism](../magnetism.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Electric current](../../circuits/electric_current/electric_current.md), [Size of the magnetic force on a charge](../magnetic_force_on_charge/magnetic_force_on_charge.md)
- **Used to derive:** [Torque on a current loop in a magnetic field](../dipole_torque/dipole_torque.md), [Force between two parallel wires](../parallel_wire_force/parallel_wire_force.md)
- **Related:** [DC motor torque](../../electric_motors/dc_motor_torque/dc_motor_torque.md)
- **Situations:** [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md)
- **Objects:** [Motor](../../../../objects/motor/motor.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/11-4-magnetic-force-on-a-current-carrying-conductor>: Magnetic force on a straight wire
<!-- END GENERATED: links -->
