---
tags: [rule, experimental]
---

# Magnetic field in a simple material

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
B = (1 + chi) * B_0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `B` | magnetic field inside the material | `T` |
| `chi` | measured magnetic susceptibility | none |
| `B_0` | field the same currents would make without the material | `T` |

- **Conditions:** `chi > -1`
- **Assumes:** linear material with the same properties in every direction; material completely fills a long, straight coil; constant temperature
- **Doesn't apply to:** iron and other materials with strong magnetic memory; shapes that create significant extra fields
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Susceptibility shows how strongly a material responds to a magnetic field. Weakly magnetic materials slightly strengthen the field if it's positive, or weaken it if it's negative.

## Worked example

With `χ = 2.0 × 10⁻⁵` and `B₀ = 1.0 T`, the field is about 1.00002 T (made-up values).

## When it works

Other shapes create extra effects, so don't use this without changes. Iron's response can depend on its history and level off at strong fields.

## Common mistakes

- Using one constant susceptibility for iron.
- Using it without changes for a short magnet.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetic materials](../magnetic_materials.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Related:** [Magnetic field around a long wire](../../../electromagnetism/magnetism/wire_magnetic_field/wire_magnetic_field.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/12-7-magnetism-in-matter>: Magnetic susceptibility and magnetic materials
<!-- END GENERATED: links -->
