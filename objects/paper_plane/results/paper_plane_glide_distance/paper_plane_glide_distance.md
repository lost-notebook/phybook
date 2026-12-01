---
tags: [result, derived]
---

# Paper plane: steady glide distance

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d = r_LD * h
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d` | horizontal distance | `m` |
| `r_LD` | lift-to-drag ratio | none |
| `h` | height lost during the steady glide | `m` |

- **Conditions:** `h > 0`; `r_LD > 0`
- **Assumes:** still air; steady glide the whole way down; constant lift-to-drag ratio
- **Doesn't apply to:** the throw; turns, loops or stalls; wind
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is how far the plane travels horizontally while losing height `h` in a steady glide.

## Worked example

A paper plane has a lift-to-drag ratio of 5.0 and loses 2.0 m of height (made-up values). It travels `5.0 × 2.0 = 10 m`.

## When it works

Use only the height lost **after the glide becomes steady**. A real throw may climb, turn, speed up or stall. Any of these can change the distance.

## Common mistakes

- Including height lost before the glide is steady.
- Assuming a harder throw changes the steady glide distance.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Paper plane](../../paper_plane.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Builds on:** [Lift-to-drag ratio](../../../../physics/fluid_dynamics/lift/lift_to_drag_ratio/lift_to_drag_ratio.md), [Steady glide](../../../../physics/fluid_dynamics/lift/glide_ratio/glide_ratio.md)
- **Situations:** [Paper plane: Steady glide](../../situations/paper_plane_gliding.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/glide-angle/>: How the glide angle relates to lift and drag
- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/lift-to-drag-ratio/>: How the lift-to-drag ratio affects gliding
<!-- END GENERATED: links -->
