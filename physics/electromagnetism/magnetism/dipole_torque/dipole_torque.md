---
tags: [rule, derived]
---

# Torque on a current loop in a magnetic field

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
tau = m_d * B * sin(theta)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau` | size of the torque on the loop | `N*m` |
| `m_d` | size of the loop's magnetic dipole moment | `A*m^2` |
| `B` | size of the magnetic field | `T` |
| `theta` | angle between the dipole moment and the field | `rad` |

- **Conditions:** `m_d >= 0`; `B >= 0`
- **Assumes:** uniform magnetic field; flat rectangular loop or coil; the axis it turns about is at right angles to the field; steady current
- **Doesn't apply to:** fields that change from place to place
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A magnetic field turns a current loop until its dipole moment lines up with the field, much like a compass needle. The torque is largest when the moment is at right angles to the field, and **zero when they line up**. This is how electric motors and meters turn.

## Worked example

A made-up coil with `m_d = 0.020 A·m²` sits in a 0.50 T field at 30° to it. The torque is `τ = 0.020 × 0.50 × sin(30°) = 0.0050 N·m`.

## When it works

Use it in a uniform field. Phybook proves it only for a rectangular loop, which is why the conditions say rectangular. The source states that the same result holds for any flat loop. In a field that changes from place to place, the loop also feels an overall push.

## Common mistakes

- Measuring the angle from the loop's flat face instead of from its dipole moment.
- Using it in a field that changes from place to place.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetism](../magnetism.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Builds on:** [Magnetic dipole moment of a coil](../magnetic_dipole_moment/magnetic_dipole_moment.md), [Magnetic force on a wire](../magnetic_force_on_wire/magnetic_force_on_wire.md)
- **Related:** [Torque](../../../classical_mechanics/rotational_motion/torque/torque.md), [DC motor torque](../../electric_motors/dc_motor_torque/dc_motor_torque.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/11-5-force-and-torque-on-a-current-loop>: Torque on a rectangular current loop, and the same result for any flat loop
<!-- END GENERATED: links -->
