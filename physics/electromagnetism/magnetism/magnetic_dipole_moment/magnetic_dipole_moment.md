---
tags: [rule, definition]
---

# Magnetic dipole moment of a coil

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
m_d = N * I * A
```

| Symbol | Meaning | Unit |
|---|---|---|
| `m_d` | size of the magnetic dipole moment | `A*m^2` |
| `N` | number of turns | none |
| `I` | current in the wire | `A` |
| `A` | area of one turn | `m^2` |

- **Conditions:** `N > 0`; `A > 0`; `I >= 0`
- **Assumes:** flat loop or flat coil; every turn has the same area and current
- **Doesn't apply to:** loops that aren't flat; magnetism from electron spin
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A current loop acts like a small magnet. Its **magnetic dipole moment** measures how strongly. It points straight out of the loop, following the right-hand rule. More turns, more current or a bigger area give a stronger magnet.

## Worked example

A made-up flat coil has 50 turns of area 0.0020 m² and carries 0.20 A. Its moment is `m_d = 50 × 0.20 × 0.0020 = 0.020 A·m²`.

## When it works

Use it for flat loops and flat coils. It gives only the size; the direction comes from the right-hand rule. It doesn't cover magnets made by electron spin.

## Common mistakes

- Using the area of the whole wire bundle instead of one turn.
- Mixing up `m_d` with `mu_0`, the permeability of empty space.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetism](../magnetism.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Used to derive:** [Torque on a current loop in a magnetic field](../dipole_torque/dipole_torque.md)
- **Related:** [Electron spin component](../../../quantum_mechanics/angular_momentum_and_spin/electron_spin/electron_spin.md), [Magnetic field of a dipole, such as Earth's](../../../earth_and_environmental_physics/geomagnetism/geomagnetic_dipole_field/geomagnetic_dipole_field.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/11-5-force-and-torque-on-a-current-loop>: Magnetic dipole moment of a loop and of a coil with N turns
<!-- END GENERATED: links -->
