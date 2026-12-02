---
tags: [rule, law]
---

# Size of a flexible polymer chain

<!-- BEGIN GENERATED: facts -->
**Law**

```text
R_rms = b * sqrt(N)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R_rms` | typical (root-mean-square) distance between the chain's two ends | `m` |
| `b` | length of each straight segment | `m` |
| `N` | number of segments | none |

- **Conditions:** `b > 0`; `N >= 1`
- **Assumes:** segments of fixed length; each segment points in a random direction, independent of the others; the chain can cross itself
- **Doesn't apply to:** stretched chains; stiff chains shorter than their effective segment length
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A long, floppy polymer, like a strand of plastic or DNA, is crumpled up. Its ends are typically only **`b` times the square root of `N`** apart, much less than its full length `N * b`. This is the same maths as a random walk, which Feynman works out step by step.

## Worked example

A made-up chain has 10 000 segments, each `1.0 × 10⁻⁹ m` long. Its ends are typically `R_rms = 1.0 × 10⁻⁹ × √10000 = 1.0 × 10⁻⁷ m` apart, although its full length is `1.0 × 10⁻⁵ m`.

## When it works

It's an ideal model. Real chains can't pass through themselves, so in a good solvent they are larger, and increasingly so for longer chains. Stiff chains need `b` to be their effective segment length. Stretched chains don't follow it.

## Common mistakes

- Using the full length of the chain as its size.
- Using it for a stretched or stiff chain.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Soft matter](../soft_matter.md)
- **Fields:** [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md)
- **Related:** [Spread of a randomly moving particle](../brownian_rms_displacement/brownian_rms_displacement.md), [Spring constant of a flexible polymer chain](../entropic_spring_constant/entropic_spring_constant.md)

## Sources

- <https://www.feynmanlectures.caltech.edu/I_41.html>: A random walk of N steps of length L ends a typical distance √N·L away
- <https://ocw.mit.edu/courses/8-592j-statistical-physics-in-biology-spring-2011/afed9fbb5156284a97009a780f56a8a2_MIT8_592JS11_lec10.pdf>: A freely jointed chain has the same spread as a random walk
<!-- END GENERATED: links -->
