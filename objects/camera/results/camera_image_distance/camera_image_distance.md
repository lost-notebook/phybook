---
tags: [result, derived]
---

# Camera: distance from lens to sensor

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d_i = f * d_o / (d_o - f)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d_i` | distance from the lens to the sensor for a sharp image | `m` |
| `f` | focal length | `m` |
| `d_o` | distance from the object to the lens | `m` |

- **Conditions:** `f > 0`; `d_o > f`
- **Assumes:** thin converging lens; object is farther away than the focal length
- **Doesn't apply to:** objects at or inside the focal length
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the distance between the lens and sensor needed for a sharp image. For a very distant object, it's almost equal to the focal length.

## Worked example

A 0.050 m lens focuses on something 2.0 m away (made-up values). The sensor must be `0.050 × 2.0 / (2.0 − 0.050) ≈ 0.0513 m` from the lens.

## When it works

Use it when `d_o > f`. At or inside the focal length, the lens can't form a real image on the sensor. In a real lens, measure from its optical reference points, called principal planes.

## Common mistakes

- Using it for an object inside the focal length.
- Measuring from the front of a thick camera lens.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Camera](../../camera.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Builds on:** [Thin lens equation](../../../../physics/optics/lenses_and_mirrors/thin_lens_equation/thin_lens_equation.md)
- **Situations:** [Camera: Focused on an object](../../situations/camera_focused.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/2-4-thin-lenses>: The thin lens equation
<!-- END GENERATED: links -->
