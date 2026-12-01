---
tags: [rule, derived]
---

# Dark lines from a single slit

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
a * sin(theta) = m * lam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a` | slit width | `m` |
| `theta` | angle from straight ahead | `rad` |
| `m` | dark line number: ±1, ±2, ..., but not 0 | none |
| `lam` | wavelength | `m` |

- **Conditions:** `a > 0`; `lam > 0`; `m is a whole number but not 0`
- **Assumes:** light with one wavelength hits the slit straight on; pattern is viewed far away
- **Doesn't apply to:** patterns close to the slit
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Light spreads out after passing through a narrow slit. Split the slit into `2m` equal strips. At each dark line, light from neighbouring strips differs by **half a wavelength**, so it cancels. Lean uses this condition. **This formula gives dark lines**, unlike the double-slit formula.

## Worked example

A 0.00010 m slit is lit with 500 nm light. At the first dark line, `sin θ = 5.0 × 10⁻⁷ / (1.0 × 10⁻⁴) = 0.0050` (made-up values).

## When it works

Use it far from the slit, or with a lens that focuses the light. The centre, where `m = 0`, is bright. A narrower slit spreads the light more.

## Common mistakes

- Using `m = 0`.
- Thinking this formula gives the bright lines.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Diffraction](../diffraction.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)
- **Related:** [Bright lines from a double slit](../../optical_interference/double_slit_maxima/double_slit_maxima.md), [Rayleigh's resolution limit](../rayleigh_criterion/rayleigh_criterion.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/4-1-single-slit-diffraction>: Where the dark lines appear
<!-- END GENERATED: links -->
