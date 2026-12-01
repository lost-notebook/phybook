---
tags: [rule, derived]
---

# Bright lines from a diffraction grating

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d * sin(theta) = m * lam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d` | distance between the middles of neighbouring slits | `m` |
| `theta` | angle from straight ahead | `rad` |
| `m` | line number: 0, ±1, ±2, ... | none |
| `lam` | wavelength | `m` |

- **Conditions:** `d > 0`; `lam > 0`; `m is a whole number`
- **Assumes:** light with one wavelength hits the slits straight on; pattern is viewed far away; waves at the slits are in step
- **Doesn't apply to:** patterns close to the slits; light arriving at an angle
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A grating has many evenly spaced slits. Its bright lines are at the same angles as a double slit with the same spacing, but they're **much sharper**. This makes gratings useful for separating colours.

Lean starts with the path difference between neighbouring slits, `Δ = d sin θ`, and the bright-line condition, `Δ = mλ`.

## Worked example

A grating has 500 000 lines per metre, so its slits are 2.0 × 10⁻⁶ m apart. For 500 nm light and `m = 1`, `sin θ = 5.0 × 10⁻⁷ / (2.0 × 10⁻⁶) = 0.25`, so the angle is about 14° (made-up values).

## When it works

Use it for light that hits the grating straight on and is viewed far away. `|mλ/d|` can't be more than 1. Light at an angle needs another term.

## Common mistakes

- Using the number of lines per metre as `d`. Take its reciprocal.
- Using a value of `m` that would need `sin θ` to be more than 1.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Diffraction](../diffraction.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Related:** [Bright lines from a double slit](../../optical_interference/double_slit_maxima/double_slit_maxima.md), [Bragg's law](../../../condensed_matter/crystals/bragg_law/bragg_law.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/4-4-diffraction-gratings>: Where the bright lines appear
<!-- END GENERATED: links -->
