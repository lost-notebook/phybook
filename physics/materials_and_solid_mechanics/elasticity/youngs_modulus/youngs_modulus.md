---
tags: [rule, experimental]
---

# Hooke's law for materials

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
sigma = E * eps
```

| Symbol | Meaning | Unit |
|---|---|---|
| `sigma` | normal stress | `Pa` |
| `E` | measured Young's modulus | `Pa` |
| `eps` | strain in the same direction | none |

- **Conditions:** `E > 0`
- **Assumes:** pulled or squashed in one direction only; small strains, within the linear elastic range; constant temperature
- **Doesn't apply to:** after yielding; stress in several directions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Young's modulus measures how stiff a material is. A stiffer material stretches less under the same stress. **Stiffness isn't the same as strength.**

## Worked example

Steel with `E = 2.0 × 10¹¹ Pa` has a strain of 0.00050. Its stress is `2.0 × 10¹¹ × 0.00050 = 1.0 × 10⁸ Pa` (made-up strain).

## When it works

Use it before the material yields, when stress acts in only one direction. Rubber and plastics may not follow it closely.

## Common mistakes

- Using it after the material has yielded.
- Using it without changes when stress acts in several directions.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Elasticity](../elasticity.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Used to derive:** [Bending stress](../../bending/bending_stress/bending_stress.md), [Stretch of a rod](../rod_extension/rod_extension.md), [Thermal stress in a fixed bar](../../thermal_expansion/thermal_stress/thermal_stress.md)
- **Related:** [Hooke's law for a spring](../../../classical_mechanics/forces/spring_force/spring_force.md), [Hooke's law for shear](../shear_modulus/shear_modulus.md)
- **Situations:** [Loaded shelf: Carrying an even load](../../../../objects/loaded_shelf/situations/loaded_shelf_even_load.md), [Paper clip: Being bent back and forth](../../../../objects/paper_clip/situations/paper_clip_bending.md)
- **Objects:** [Loaded shelf](../../../../objects/loaded_shelf/loaded_shelf.md), [Paper clip](../../../../objects/paper_clip/paper_clip.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-3-stress-strain-and-elastic-modulus>: Stress, strain and elastic moduli
<!-- END GENERATED: links -->
