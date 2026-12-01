---
tags: [rule, definition]
---

# Image magnification

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
M = -d_i / d_o
```

| Symbol | Meaning | Unit |
|---|---|---|
| `M` | magnification | none |
| `d_i` | image distance, with its sign | `m` |
| `d_o` | object distance | `m` |

- **Conditions:** `d_o > 0`
- **Assumes:** thin lens or curved mirror; rays stay close to its axis
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Magnification compares the sizes of the image and object. A **negative** value means the image is upside down.

## Worked example

With `d_i = 0.30 m` and `d_o = 0.60 m`, `M = −0.30 / 0.60 = −0.50`. The image is upside down and half the object's size (made-up values).

## When it works

Use the same sign rules as the lens or mirror equation. This isn't how much a microscope or telescope magnifies what you see. That's called angular magnification.

## Common mistakes

- Ignoring the minus sign.
- Using it as a telescope's magnifying power.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lenses and mirrors](../lenses_and_mirrors.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Related:** [Thin lens equation](../thin_lens_equation/thin_lens_equation.md), [Curved mirror equation](../mirror_equation/mirror_equation.md)
- **Situations:** [Camera: Focused on an object](../../../../objects/camera/situations/camera_focused.md)
- **Objects:** [Camera](../../../../objects/camera/camera.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/2-4-thin-lenses>: Magnification and what its sign means
<!-- END GENERATED: links -->
