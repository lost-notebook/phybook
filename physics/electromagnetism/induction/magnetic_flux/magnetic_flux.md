---
tags: [rule, definition]
---

# Magnetic flux

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Phi = B * A * cos(theta)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Phi` | magnetic flux | `Wb` |
| `B` | size of the magnetic field | `T` |
| `A` | flat area | `m^2` |
| `theta` | angle between the field and a line straight out of the area | `rad` |

- **Conditions:** `B >= 0`; `A > 0`
- **Assumes:** uniform field across a flat area
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Magnetic flux measures how much magnetic field passes through an area. It's largest when the field goes straight through, and zero when the field runs along the surface.

## Worked example

A 0.20 T field goes straight through a 0.010 m² loop (made-up values). The flux is `0.20 × 0.010 × cos 0° = 0.0020 Wb`.

## When it works

Use it for a uniform field and a flat area. Otherwise, add up the flux through small pieces of the area.

## Common mistakes

- Measuring the angle from the surface instead of from a line straight out of it.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Induction](../induction.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Related:** [Faraday's law for a coil](../faraday_coil/faraday_coil.md), [Voltage across a moving rod](../motional_emf/motional_emf.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/13-1-faradays-law>: Magnetic flux through an area
<!-- END GENERATED: links -->
