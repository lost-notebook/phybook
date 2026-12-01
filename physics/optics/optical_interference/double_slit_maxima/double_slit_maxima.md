---
tags: [rule, derived]
---

# Bright lines from a double slit

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d * sin(theta) = m * lam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d` | distance between the middles of the slits | `m` |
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

Light from the two slits travels different distances. Where the difference is a **whole number of wavelengths**, the waves arrive in step and make a bright line.

Lean starts with the path difference between neighbouring slits, `Δ = d sin θ`, and the bright-line condition, `Δ = mλ`.

## Worked example

Slits 0.00010 m apart are lit with 500 nm light. For `m = 1`, `sin θ = 5.0 × 10⁻⁷ / (1.0 × 10⁻⁴) = 0.0050` (made-up values).

## When it works

Use it when the screen is far away, or a lens focuses the light. The light at the two slits must be in step. Each slit also spreads its own light, which can make some lines dim or missing.

## Common mistakes

- Using slit width instead of the distance between the slits.
- Swapping the rules for bright and dark lines.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Interference](../optical_interference.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Related:** [Adding waves](../../../waves_and_acoustics/wave_interference/wave_superposition/wave_superposition.md), [Bright lines from a diffraction grating](../../diffraction/diffraction_grating_maxima/diffraction_grating_maxima.md), [Dark lines from a single slit](../../diffraction/single_slit_minima/single_slit_minima.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/3-2-mathematics-of-interference>: Where the bright lines appear
<!-- END GENERATED: links -->
