---
tags: [rule, definition]
---

# Rayleigh's resolution limit

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
theta = 1.22 * lam / D
```

| Symbol | Meaning | Unit |
|---|---|---|
| `theta` | smallest angle between two points that can just be told apart | `rad` |
| `lam` | wavelength | `m` |
| `D` | diameter of the opening | `m` |

- **Conditions:** `lam > 0`; `D > 0`
- **Assumes:** round opening; limited only by diffraction; two equally bright points whose light isn't in step; small angle
- **Doesn't apply to:** openings that aren't round
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Diffraction limits how much detail a camera, telescope or eye can show. A larger opening or shorter wavelength shows finer detail. This is an **agreed guideline**, not a sharp limit.

## Worked example

A 0.010 m opening with 500 nm light gives `θ = 1.22 × 5.0 × 10⁻⁷ / 0.010 = 6.1 × 10⁻⁵ rad` (made-up values).

## When it works

Use it when diffraction is the main limit. Poor focus, lens faults, moving air and sensor pixels can make detail worse.

## Common mistakes

- Using the radius of the opening.
- Thinking extra magnification removes this limit.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Diffraction](../diffraction.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Related:** [Dark lines from a single slit](../single_slit_minima/single_slit_minima.md)
- **Situations:** [Camera: Focused on an object](../../../../objects/camera/situations/camera_focused.md)
- **Objects:** [Camera](../../../../objects/camera/camera.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/4-5-circular-apertures-and-resolution>: Rayleigh's criterion for a round opening
<!-- END GENERATED: links -->
