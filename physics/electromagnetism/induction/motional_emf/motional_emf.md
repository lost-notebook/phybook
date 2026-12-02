---
tags: [rule, derived]
---

# Voltage across a moving rod

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
emf = B * l * v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `emf` | size of the voltage made | `V` |
| `B` | size of the magnetic field | `T` |
| `l` | length of the rod | `m` |
| `v` | speed of the rod | `m/s` |

- **Conditions:** `B >= 0`; `l > 0`; `v >= 0`
- **Assumes:** uniform magnetic field; the field, the rod and its velocity are all at right angles to each other; the rod moves at a steady speed
- **Doesn't apply to:** rods moving at an angle to the field; fields that change from place to place
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When a metal rod moves through a magnetic field, the field pushes on the charges inside it, along the rod. This piles up charge at one end, which makes a **voltage** between the ends. **Faster rods, longer rods and stronger fields** give more voltage. If the rod slides along rails that close a circuit, Faraday's law gives the same answer from the growing flux, so don't add the two together. Generators use this idea.

## Worked example

A made-up rod 0.20 m long moves at 3.0 m/s across a 0.50 T field. The voltage is `emf = 0.50 × 0.20 × 3.0 = 0.30 V`.

## When it works

Use it when the field, the rod and its velocity are all at right angles, and the field is the same everywhere. For other directions, this simple formula doesn't apply. It gives only the size; Lenz's law gives the direction. The voltage is there even without a closed circuit, but current flows only if the circuit is closed.

## Common mistakes

- Using it when the rod, field and velocity aren't all at right angles.
- Adding this voltage to the one from Faraday's law for the same rod: they describe the same effect.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Induction](../induction.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Size of the magnetic force on a charge](../../magnetism/magnetic_force_on_charge/magnetic_force_on_charge.md)
- **Related:** [Faraday's law for a coil](../faraday_coil/faraday_coil.md), [Magnetic flux](../magnetic_flux/magnetic_flux.md), [Motor back-EMF](../../electric_motors/motor_back_emf/motor_back_emf.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/13-3-motional-emf>: Voltage made by a rod moving through a magnetic field, and that it can be worked out from the magnetic force on its charges
<!-- END GENERATED: links -->
