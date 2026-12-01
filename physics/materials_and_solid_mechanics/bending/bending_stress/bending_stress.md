---
tags: [rule, derived]
---

# Bending stress

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
sigma = M * y / I
```

| Symbol | Meaning | Unit |
|---|---|---|
| `sigma` | stress, positive when pulled | `Pa` |
| `M` | bending moment, positive if it stretches the side where y is positive | `N*m` |
| `y` | distance from the unstretched layer, with its sign | `m` |
| `I` | second moment of area | `m^4` |

- **Conditions:** `I > 0`
- **Assumes:** small rotations, and small strains within the elastic range; uniform material with the same properties in every direction; long, slender, straight beam; flat cross-sections stay flat and at right angles to the beam; bending about a main axis of the cross-section; no stretching force along the beam; constant temperature
- **Doesn't apply to:** large bends; short, deep beams; after yielding
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Stress is zero at the unstretched layer and greatest at the **outer surfaces**. Lean covers bending in **either direction**, and a straight beam with no moment.

For a bent beam, it starts with `M = s E I / R_b`, where `s` is 1 or −1 for the bend direction and `R_b` stays positive. It then uses strain and Young's modulus. For a straight beam, it starts with no moment and no strain.

## Worked example

With `M = 20 N·m`, `y = 0.010 m` and `I = 1.3 × 10⁻⁷ m⁴`, the stress is `20 × 0.010 / (1.3 × 10⁻⁷) ≈ 1.5 × 10⁶ Pa` (made-up values).

## When it works

Use it for small bends in slender beams before they yield, away from supports and sudden shape changes. Short, deep beams need to include more shear effects.

## Common mistakes

- Using total height instead of the distance from the unstretched layer.
- Using it after the material yields.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Bending](../bending.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Builds on:** [Bending strain](../bending_strain/bending_strain.md), [Hooke's law for materials](../../elasticity/youngs_modulus/youngs_modulus.md)
- **Related:** [Second moment of area of a rectangle](../rectangle_second_moment/rectangle_second_moment.md), [Sag of a beam with a central load](../beam_sag_point_load/beam_sag_point_load.md), [Sag of a beam with an even load](../beam_sag_uniform_load/beam_sag_uniform_load.md), [Von Mises stress](../../stress/von_mises_stress/von_mises_stress.md)
- **Situations:** [Loaded shelf: Carrying an even load](../../../../objects/loaded_shelf/situations/loaded_shelf_even_load.md)
- **Objects:** [Loaded shelf](../../../../objects/loaded_shelf/loaded_shelf.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/bstress.pdf>: Bending stress in beams
<!-- END GENERATED: links -->
