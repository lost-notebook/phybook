---
tags: [rule, derived]
---

# Surface-to-volume ratio of a sphere

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
a_v = 3 / r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a_v` | surface area divided by volume | `1/m` |
| `r` | radius of the sphere | `m` |

- **Conditions:** `r > 0`
- **Assumes:** a perfect sphere
- **Doesn't apply to:** shapes that aren't close to spheres
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Small things have **much more surface for their size** than large things. Halving the radius doubles the ratio. A nanoparticle has a large share of its atoms at its surface, which is why it can behave differently from the same material in bulk.

## Worked example

A made-up particle has a radius of `5.0 × 10⁻⁹ m`. Its ratio is `a_v = 3 / (5.0 × 10⁻⁹) = 6.0 × 10⁸ m⁻¹`.

## When it works

It's exact geometry for a perfect sphere. Other shapes have different numbers in place of 3, but the ratio still grows as size shrinks.

## Common mistakes

- Using the diameter instead of the radius.
- Using it for shapes that aren't close to spheres.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nanoscale physics](../nanoscale_physics.md)
- **Fields:** [Nanoscience](../../../../fields/field_nanoscience.md), [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md)

## Sources

- <https://openstax.org/books/biology-2e/pages/4-2-prokaryotic-cells>: Surface area and volume of a sphere, and why the ratio falls as the sphere grows
<!-- END GENERATED: links -->
