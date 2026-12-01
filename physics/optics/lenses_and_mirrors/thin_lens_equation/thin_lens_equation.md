---
tags: [rule, derived]
---

# Thin lens equation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
1 / f = 1 / d_o + 1 / d_i
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f` | focal length | `m` |
| `d_o` | distance from the object to the lens | `m` |
| `d_i` | distance from the lens to the image | `m` |

- **Conditions:** `f != 0`; `d_o > 0`; `d_i != 0`
- **Assumes:** thin lens with the same material on both sides; rays stay close to the lens axis at small angles; real image from a converging lens, for this proof
- **Doesn't apply to:** thick lenses; rays far from the lens axis
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This links a lens's focal length to the distances of the object and its sharp image. Lean uses **two pairs of similar triangles**, which both give the size of the image compared with the object. With the usual signs, the formula also covers virtual images and diverging lenses. **The proof covers real images from a converging lens.**

## Worked example

With `f = 0.050 m` and `d_o = 2.0 m`, `1/d_i = 1 / 0.050 − 1 / 2.0 = 19.5` per metre, so `d_i ≈ 0.0513 m` (made-up values).

## When it works

Use negative distances for virtual images and negative focal lengths for diverging lenses. Real lenses can blur colours or the edges of an image. Thick lenses need a fuller model.

## Common mistakes

- Forgetting to take the reciprocal at the end.
- Getting a sign wrong for a virtual image or diverging lens.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lenses and mirrors](../lenses_and_mirrors.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Used in results:** [Camera: distance from lens to sensor](../../../../objects/camera/results/camera_image_distance/camera_image_distance.md)
- **Related:** [Image magnification](../image_magnification/image_magnification.md), [Lensmaker's equation](../lensmaker_equation/lensmaker_equation.md), [Curved mirror equation](../mirror_equation/mirror_equation.md)
- **Situations:** [Camera: Focused on an object](../../../../objects/camera/situations/camera_focused.md)
- **Objects:** [Camera](../../../../objects/camera/camera.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/2-4-thin-lenses>: The thin lens equation, its signs and how it is worked out
<!-- END GENERATED: links -->
