---
tags: [rule, definition]
---

# Normal strain

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
eps = dL / L_0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `eps` | strain, positive when stretched | none |
| `dL` | change in length | `m` |
| `L_0` | original length | `m` |

- **Conditions:** `L_0 > 0`
- **Assumes:** small, even stretch
- **Doesn't apply to:** large strains
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Strain is the change in length compared with the original length, so it has no unit.

## Worked example

A 2.0 m wire stretches by 0.0010 m (made-up values). Its strain is `0.0010 / 2.0 = 0.00050`.

## When it works

Use it for small, even changes in length. Large changes often use a different definition, called true strain.

## Common mistakes

- Dividing by the new length when using this definition.
- Mixing millimetres and metres.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Strain](../strain.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Used to derive:** [Bending strain](../../bending/bending_strain/bending_strain.md), [Stretch of a rod](../../elasticity/rod_extension/rod_extension.md), [Thermal stress in a fixed bar](../../thermal_expansion/thermal_stress/thermal_stress.md)
- **Situations:** [Paper clip: Being bent back and forth](../../../../objects/paper_clip/situations/paper_clip_bending.md)
- **Objects:** [Paper clip](../../../../objects/paper_clip/paper_clip.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-3-stress-strain-and-elastic-modulus>: Stress, strain and elastic moduli
<!-- END GENERATED: links -->
