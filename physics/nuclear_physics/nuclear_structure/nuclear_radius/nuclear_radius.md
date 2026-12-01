---
tags: [rule, experimental]
---

# Approximate nuclear radius

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
r_n = r_0 * A_n**(1/3)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `r_n` | approximate nuclear radius | `m` |
| `r_0` | measured constant, about 1.2 × 10⁻¹⁵ m | `m` |
| `A_n` | number of protons and neutrons | none |

- **Conditions:** `r_0 > 0`; `A_n > 0`
- **Assumes:** not one of the lightest nuclei; roughly round nucleus
- **Doesn't apply to:** very light nuclei; accurate sizes of non-round nuclei
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A nucleus's volume is roughly proportional to its number of protons and neutrons, so most nuclei have **nearly the same density**.

## Worked example

For iron-56, the radius is about `1.2 × 10⁻¹⁵ × 56^(1/3) ≈ 4.6 × 10⁻¹⁵ m`.

## When it works

It's an estimate. Very light or non-round nuclei differ more, and radii can be defined in different ways.

## Common mistakes

- Using the number of protons for `A_n`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nuclear structure](../nuclear_structure.md)
- **Fields:** [Nuclear Physics](../../../../fields/field_nuclear_physics.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/10-1-properties-of-nuclei>: Nuclear size
<!-- END GENERATED: links -->
