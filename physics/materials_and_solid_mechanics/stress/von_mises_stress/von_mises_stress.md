---
tags: [rule, definition]
---

# Von Mises stress

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
sigma_v = sqrt(sigma**2 + 3 * tau**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `sigma_v` | von Mises stress | `Pa` |
| `sigma` | normal stress | `Pa` |
| `tau` | shear stress | `Pa` |

- **Assumes:** only one normal stress and one shear stress act; material with the same properties in every direction
- **Doesn't apply to:** brittle materials; fatigue from repeated loads; other combinations of stress
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This combines different stresses into one value that you can compare with a metal's yield strength. It's often used to predict when **ductile** metals start to bend permanently.

## Worked example

A part has a normal stress of 60 MPa and a shear stress of 40 MPa (made-up values). Its von Mises stress is `√(60² + 3 × 40²) ≈ 92` MPa.

## When it works

Use it for a bar under tension, compression or bending that's also twisted. Other combinations of stress need the full formula. Don't use it alone to predict when brittle materials break, or failure from repeated loads.

## Common mistakes

- Adding normal and shear stress directly.
- Using it alone for glass or other brittle materials.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Stress](../stress.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Related:** [Normal stress](../normal_stress/normal_stress.md), [Twisting a round shaft](../../torsion/shaft_torsion/shaft_torsion.md), [Bending stress](../../bending/bending_stress/bending_stress.md)
- **Situations:** [Loaded shelf: Carrying an even load](../../../../objects/loaded_shelf/situations/loaded_shelf_even_load.md)
- **Objects:** [Loaded shelf](../../../../objects/loaded_shelf/loaded_shelf.md)

## Sources

- <https://lmse.larc.nasa.gov/admin/public_docs/LPR_1710-15K_Final.pdf>: The formula for one normal stress and one shear stress (page 21)
- <https://web.mit.edu/course/3/3.11/www/modules/yield.pdf>: How von Mises stress is used to predict yielding. Its general formula has a misprint: the shear stresses should be squared
<!-- END GENERATED: links -->
