---
tags: [rule, derived]
---

# Voltage in a uniform electric field

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
V_ab = E * d
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_ab` | voltage from a to b | `V` |
| `E` | uniform electric field pointing from a to b | `N/C` |
| `d` | distance from a to b along the field | `m` |

- **Conditions:** `E >= 0`; `d >= 0`
- **Assumes:** uniform, steady electric field
- **Doesn't apply to:** fields that aren't uniform
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a uniform field, voltage changes by the same amount for each metre. It drops **in the direction of the field**. This also shows that N/C and V/m are the same unit.

## Worked example

Two plates are 0.010 m apart, with a uniform field of 1200 V/m between them (made-up values). The voltage is `1200 × 0.010 = 12 V`.

## When it works

It works well between wide, parallel plates that are close together, away from their edges. If the field changes, use an integral.

## Common mistakes

- Using a distance that doesn't follow the field.
- Using it near the edges of the plates.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electrostatics](../electrostatics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Electric field](../electric_field/electric_field.md), [Work](../../../classical_mechanics/energy/work/work.md), [Voltage](../voltage/voltage.md)
- **Used to derive:** [Hall voltage](../../../condensed_matter/semiconductors/hall_voltage/hall_voltage.md), [Parallel-plate capacitor](../parallel_plate_capacitor/parallel_plate_capacitor.md)
- **Situations:** [Neon sign: Starting to glow](../../../../objects/neon_sign/situations/neon_sign_starting.md)
- **Objects:** [Neon sign](../../../../objects/neon_sign/neon_sign.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/7-2-electric-potential-and-potential-difference>: Voltage and distance in a uniform electric field
<!-- END GENERATED: links -->
