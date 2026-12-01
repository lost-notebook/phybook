---
tags: [rule, definition]
---

# Electric field

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
E = F / q
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E` | electric field along one direction | `N/C` |
| `F` | electric force on the test charge along that direction | `N` |
| `q` | test charge | `C` |

- **Conditions:** `q != 0`
- **Assumes:** the test charge is small enough not to disturb the other charges
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An electric field shows how strongly electric charges around a point would push or pull on each coulomb placed there.

## Worked example

A charge of 2.0 µC feels a force of 0.010 N (made-up values). The field is `0.010 / (2.0 × 10⁻⁶) = 5000 N/C`.

## When it works

Use it for each direction separately. The force on a negative charge points in the opposite direction to the field.

## Common mistakes

- Thinking the test charge creates the field you're measuring.
- Dropping the charge's sign.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electrostatics](../electrostatics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Used to derive:** [Hall voltage](../../../condensed_matter/semiconductors/hall_voltage/hall_voltage.md), [Electric field of a point charge](../point_charge_field/point_charge_field.md), [Voltage in a uniform electric field](../uniform_field_voltage/uniform_field_voltage.md), [Drift across electric and magnetic fields](../../../plasma_physics/charged_particle_motion/exb_drift_speed/exb_drift_speed.md)
- **Related:** [Lorentz force](../../magnetism/lorentz_force/lorentz_force.md), [Electron plasma frequency](../../../plasma_physics/plasma_waves/plasma_frequency/plasma_frequency.md)
- **Situations:** [Neon sign: Starting to glow](../../../../objects/neon_sign/situations/neon_sign_starting.md)
- **Objects:** [Neon sign](../../../../objects/neon_sign/neon_sign.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/5-4-electric-field>: Electric field as force per unit of charge
<!-- END GENERATED: links -->
