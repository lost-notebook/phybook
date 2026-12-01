---
tags: [rule, derived]
---

# Bending strain

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
eps = y / R_b
```

| Symbol | Meaning | Unit |
|---|---|---|
| `eps` | strain, positive when stretched | none |
| `y` | distance from the unstretched layer, toward the outside of the bend | `m` |
| `R_b` | radius of the bend, measured to the unstretched layer | `m` |

- **Conditions:** `R_b > 0`; `y > -R_b`
- **Assumes:** starts straight; small rotations and strains; flat cross-sections stay flat; even bend
- **Doesn't apply to:** large bends, including large permanent bends
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When something bends, its outside stretches and its inside is squashed. One layer in between keeps its length. Lean compares the **lengths of two arcs** with the same angle. This comes from geometry, so it doesn't depend on the material.

## Worked example

The outside of a wire is 0.00050 m from the unstretched layer, and its bend radius is 0.50 m. Its strain is `0.00050 / 0.50 = 0.0010`, or 0.10%. Over a bent length of 0.050 m, the wire turns by only `0.050 / 0.50 = 0.10 rad` (made-up values).

## When it works

Use it for a small, even bend in something that starts straight. The source uses **small rotations**. Lean's arc calculation doesn't limit the bend's size, but that doesn't show that the model works for large bends. Phybook doesn't cover those yet.

## Common mistakes

- Using it for a large or permanent bend just because the proof works.
- Using the thickness instead of the distance to the unstretched layer.
- Measuring the radius to the inside surface without adding the distance to the unstretched layer.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Bending](../bending.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md), [Materials Physics](../../../../fields/field_materials_physics.md)
- **Builds on:** [Normal strain](../../strain/normal_strain/normal_strain.md)
- **Used to derive:** [Bending stress](../bending_stress/bending_stress.md)
- **Used in results:** [Paper clip: strain at the outside of the bend](../../../../objects/paper_clip/results/paper_clip_surface_strain/paper_clip_surface_strain.md)
- **Situations:** [Loaded shelf: Carrying an even load](../../../../objects/loaded_shelf/situations/loaded_shelf_even_load.md), [Paper clip: Being bent back and forth](../../../../objects/paper_clip/situations/paper_clip_bending.md)
- **Objects:** [Loaded shelf](../../../../objects/loaded_shelf/loaded_shelf.md), [Paper clip](../../../../objects/paper_clip/paper_clip.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/bstress.pdf>: Strain and curvature in a bent beam with small rotations (pages 1–2)
<!-- END GENERATED: links -->
