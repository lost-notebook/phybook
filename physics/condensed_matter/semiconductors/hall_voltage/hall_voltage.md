---
tags: [rule, derived]
---

# Hall voltage

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
V_H = i * B / (n * q * t)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_H` | size of the Hall voltage | `V` |
| `i` | current | `A` |
| `B` | magnetic field at right angles to the strip | `T` |
| `n` | moving charges in each cubic metre | `1/m^3` |
| `q` | size of each charge | `C` |
| `t` | strip thickness, along the magnetic field | `m` |

- **Conditions:** `i >= 0`; `B >= 0`; `n > 0`; `q > 0`; `t > 0`
- **Assumes:** flat strip with one kind of moving charge; uniform magnetic field at right angles to the strip; steady current; all charges drift at the same average speed
- **Doesn't apply to:** materials where electrons and holes both matter
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A magnetic field pushes moving charges to one side of a strip. This creates a voltage across it, until electric and magnetic forces balance. The voltage's sign shows whether **electrons or holes** carry the current. Lean uses that force balance and `i = nqvwt`, where `w` is the strip's width.

## Worked example

With `i = 0.010 A`, `B = 0.50 T`, `n = 1.0 × 10²²` per m³ and `t = 0.00010 m`, `V_H = 0.010 × 0.50 / (1.0 × 10²² × 1.602 × 10⁻¹⁹ × 0.00010) ≈ 0.031 V` (made-up values).

## When it works

Use it when one kind of charge carries almost all the current. If electrons and holes both matter, use another formula. Real materials may also need a small correction factor.

## Common mistakes

- Using the strip's width instead of its thickness.
- Using it when electrons and holes both carry much of the current.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Semiconductors](../semiconductors.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Electric field](../../../electromagnetism/electrostatics/electric_field/electric_field.md), [Size of the magnetic force on a charge](../../../electromagnetism/magnetism/magnetic_force_on_charge/magnetic_force_on_charge.md), [Voltage in a uniform electric field](../../../electromagnetism/electrostatics/uniform_field_voltage/uniform_field_voltage.md)
- **Related:** [Drift across electric and magnetic fields](../../../plasma_physics/charged_particle_motion/exb_drift_speed/exb_drift_speed.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-6-semiconductors-and-doping>: The Hall effect and charge concentration
<!-- END GENERATED: links -->
