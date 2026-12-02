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
- **Assumes:** uniform magnetic field; the field, the rod and its velocity are all at right angles to each other; the rod slides along rails that close the circuit
- **Doesn't apply to:** rods moving at an angle to the field; fields that change from place to place
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When a rod slides through a magnetic field on rails, the loop it makes grows, so the magnetic flux through it changes. Faraday's law says this makes a voltage. **Faster rods, longer rods and stronger fields** give more voltage. Generators use this idea.

## Worked example

A made-up rod 0.20 m long moves at 3.0 m/s across a 0.50 T field. The voltage is `emf = 0.50 × 0.20 × 3.0 = 0.30 V`.

## When it works

Use it when the field, rod and velocity are all at right angles. If the rod moves at an angle, only the part of the velocity across the field counts. It gives only the size; Lenz's law gives the direction.

## Common mistakes

- Using the full speed when the rod moves at an angle to the field.
- Forgetting that the circuit must be closed for current to flow.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Induction](../induction.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Faraday's law for a coil](../faraday_coil/faraday_coil.md)
- **Related:** [Magnetic flux](../magnetic_flux/magnetic_flux.md), [Motor back-EMF](../../electric_motors/motor_back_emf/motor_back_emf.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/13-3-motional-emf>: Voltage made by a rod moving through a magnetic field, from Faraday's law
<!-- END GENERATED: links -->
