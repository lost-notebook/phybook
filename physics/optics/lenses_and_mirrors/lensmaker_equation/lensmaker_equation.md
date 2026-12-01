---
tags: [rule, derived]
---

# Lensmaker's equation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
1 / f = (n - 1) * (1 / R_1 - 1 / R_2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f` | focal length | `m` |
| `n` | lens index divided by the surrounding material's index | none |
| `R_1` | radius of the first surface, positive if its centre is on the far side | `m` |
| `R_2` | radius of the second surface, using the same sign rule | `m` |

- **Conditions:** `f != 0`; `n > 0`; `n != 1`; `R_1 != 0`; `R_2 != 0`; `R_1 != R_2`
- **Assumes:** thin lens with the same material on both sides; rays stay close to the lens axis at small angles
- **Doesn't apply to:** thick lenses; lenses with no finite focal length; flat surfaces (this proof needs finite radii)
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Focal length depends on how much the lens material bends light and how curved its surfaces are. Lean starts with the small-angle formula for bending at **each** surface, with the object far away. The first surface's image becomes the second surface's object.

## Worked example

With `n = 1.5`, `R_1 = 0.10 m` and `R_2 = −0.10 m`, `1/f = (1.5 − 1) × (1 / 0.10 + 1 / 0.10) = 10` per metre, so `f = 0.10 m` (made-up values).

## When it works

Use it for thin lenses with two curved surfaces and a finite focal length. This proof doesn't cover flat surfaces, so **never enter 0 as a flat surface's radius**. For a lens in water, divide its index by water's index. The focal length changes slightly with colour.

## Common mistakes

- Using the wrong sign for `R_2`. It's negative for an ordinary lens that curves outward on both sides.
- Using a lens's index in air when it's underwater.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lenses and mirrors](../lenses_and_mirrors.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Related:** [Snell's law](../../refraction/snells_law/snells_law.md), [Thin lens equation](../thin_lens_equation/thin_lens_equation.md)
- **Situations:** [Camera: Focused on an object](../../../../objects/camera/situations/camera_focused.md)
- **Objects:** [Camera](../../../../objects/camera/camera.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/2-4-thin-lenses>: The lensmaker's equation and how it is worked out
<!-- END GENERATED: links -->
