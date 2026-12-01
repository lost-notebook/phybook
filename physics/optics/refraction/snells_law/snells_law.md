---
tags: [rule, law]
---

# Snell's law

<!-- BEGIN GENERATED: facts -->
**Law**

```text
n_1 * sin(theta_1) = n_2 * sin(theta_2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `n_1` | refractive index of material 1 | none |
| `theta_1` | angle in material 1 | `rad` |
| `n_2` | refractive index of material 2 | none |
| `theta_2` | angle in material 2 | `rad` |

- **Conditions:** `n_1 > 0`; `n_2 > 0`
- **Assumes:** smooth boundary; materials that look the same in every direction; very little absorption; light treated as rays
- **Doesn't apply to:** materials where the index depends on direction
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Light changes direction when its speed changes at a boundary. In a material with a higher index, it bends **toward** the normal. Measure both angles from the normal.

## Worked example

Light passes from air (`n = 1.0`) into glass (`n = 1.5`) at 30° from the normal. So `sin θ₂ = 0.50 / 1.5 ≈ 0.33`, and the new angle is about 19° (made-up values).

## When it works

Use each material's index for that colour. If this would need `sin θ₂` to be more than 1, all the light reflects.

## Common mistakes

- Measuring angles from the surface.
- Expecting bending when light hits the boundary straight on.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Refraction](../refraction.md)
- **Fields:** [Optics](../../../../fields/field_optics.md), [Photonics](../../../../fields/field_photonics.md)
- **Used to derive:** [Numerical aperture of an optical fibre](../../optical_fibres/fibre_numerical_aperture/fibre_numerical_aperture.md), [Critical angle](../../reflection/critical_angle/critical_angle.md)
- **Related:** [Refractive index](../refractive_index/refractive_index.md), [Lensmaker's equation](../../lenses_and_mirrors/lensmaker_equation/lensmaker_equation.md)
- **Situations:** [Camera: Focused on an object](../../../../objects/camera/situations/camera_focused.md), [Fibre-optic cable: Sending light](../../../../objects/fibre_optic_cable/situations/fibre_optic_cable_sending.md)
- **Objects:** [Camera](../../../../objects/camera/camera.md), [Fibre-optic cable](../../../../objects/fibre_optic_cable/fibre_optic_cable.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/1-3-refraction>: Snell's law
<!-- END GENERATED: links -->
