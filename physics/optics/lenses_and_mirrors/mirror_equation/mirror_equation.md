---
tags: [rule, derived]
---

# Curved mirror equation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
1 / d_o + 1 / d_i = 2 / R
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d_o` | distance from the object to the mirror | `m` |
| `d_i` | distance from the image to the mirror | `m` |
| `R` | radius of the mirror's curve | `m` |

- **Conditions:** `d_o > 0`; `d_i != 0`; `R != 0`
- **Assumes:** spherical mirror; rays stay close to the mirror's axis at small angles; real image from a concave mirror, with the object beyond its centre, for this proof
- **Doesn't apply to:** rays far from the mirror's axis
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A curved mirror's focal length is **half its radius**, `f = R/2`. Lean uses two pairs of similar triangles. With the usual signs, the formula also covers other positions and convex mirrors. **The proof covers a real image from a concave mirror, with the object beyond its centre.**

## Worked example

With `R = 0.40 m` and `d_o = 0.60 m`, `1/d_i = 2 / 0.40 − 1 / 0.60 ≈ 3.33` per metre, so `d_i = 0.30 m` (made-up values).

## When it works

Use a negative `R` for convex mirrors and a negative `d_i` for virtual images. Rays far from the axis make the image blurry.

## Common mistakes

- Using `R` as the focal length.
- Getting the sign wrong for a convex mirror.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lenses and mirrors](../lenses_and_mirrors.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Related:** [Law of reflection](../../reflection/law_of_reflection/law_of_reflection.md), [Thin lens equation](../thin_lens_equation/thin_lens_equation.md), [Image magnification](../image_magnification/image_magnification.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/2-2-spherical-mirrors>: The mirror equation, its signs and how it is worked out
<!-- END GENERATED: links -->
