---
tags: [rule, derived]
---

# Steady glide

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d / h = L / F_d
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d` | horizontal distance travelled through the air | `m` |
| `h` | height lost | `m` |
| `L` | size of the lift | `N` |
| `F_d` | size of the drag | `N` |

- **Conditions:** `h > 0`; `F_d > 0`
- **Assumes:** no engine thrust; still air; steady speed and direction; weight, lift and drag are the only forces
- **Doesn't apply to:** powered flight; changing speed or direction; wind, unless distance is measured through the air
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a steady glide, an aircraft moves forward `L/F_d` metres for each metre of height it loses. Lean proves this by balancing weight, lift and drag along and across the flight path.

## Worked example

A paper plane with `L/F_d = 5.0` starts 2.0 m above the floor (made-up values). In a steady glide, it travels `5.0 × 2.0 = 10 m` horizontally.

## When it works

Use it in still air, once the speed and direction are steady. Wind and rising or sinking air change how far it travels over the ground. It doesn't cover the throw at the start.

## Common mistakes

- Including the throw, when the speed is still changing.
- Using distance over the ground when there's wind.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lift](../lift.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Builds on:** [Weight on a slope](../../../classical_mechanics/forces/weight_on_slope/weight_on_slope.md), [Newton's second law](../../../classical_mechanics/dynamics/newton_second_law/newton_second_law.md)
- **Used in results:** [Paper plane: steady glide distance](../../../../objects/paper_plane/results/paper_plane_glide_distance/paper_plane_glide_distance.md)
- **Related:** [Lift-to-drag ratio](../lift_to_drag_ratio/lift_to_drag_ratio.md)
- **Situations:** [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md)
- **Objects:** [Paper plane](../../../../objects/paper_plane/paper_plane.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/glide-angle/>: How the glide angle relates to lift and drag
<!-- END GENERATED: links -->
