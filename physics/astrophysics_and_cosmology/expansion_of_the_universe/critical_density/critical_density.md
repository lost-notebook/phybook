---
tags: [rule, definition]
---

# Critical density of the universe

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
rho_c = 3 * H**2 / (8 * pi * G)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `rho_c` | critical mass density | `kg/m^3` |
| `H` | Hubble parameter | `1/s` |
| `G` | gravitational constant | `m^3/(kg*s^2)` |

- **Conditions:** `G > 0`
- **Assumes:** universe that is the same everywhere and in every direction; density counted as mass per volume
- **Doesn't apply to:** regions that aren't typical of the whole universe
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The **critical density** is the density that makes space **flat** at a given expansion rate. More than this and space curves like a sphere; less and it curves the other way. It is tiny: a few hydrogen atoms per cubic metre.

## Worked example

For a made-up Hubble parameter of `2.2 × 10⁻¹⁸ /s`, `rho_c = 3 × (2.2 × 10⁻¹⁸)² / (8π × 6.674 × 10⁻¹¹) = 8.7 × 10⁻²⁷ kg/m³`.

## When it works

This version is a mass density. Some books use an energy density instead, which is this value times `c_0**2`. Don't mix the two.

## Common mistakes

- Mixing up mass density and energy density.
- Using the Hubble constant in km/s per megaparsec without converting to 1/s.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Expansion of the universe](../expansion_of_the_universe.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Hubble–Lemaître law](../hubble_law/hubble_law.md), [Density parameter of the universe](../density_parameter/density_parameter.md), [Expansion rate of a flat universe (Friedmann equation)](../friedmann_flat/friedmann_flat.md)

## Sources

- <https://ocw.mit.edu/courses/8-286-the-early-universe-fall-2013/b5efb8ea692fa31dec3e3263f97b2296_MIT8_286F13_q3review.pdf>: Critical density and the density parameter
- <https://ocw.mit.edu/courses/8-286-the-early-universe-fall-2013/16163bd7e7d317ede49c779b99ca9f23_MIT8_286F13_q1review.pdf>: Critical mass density for a flat universe
<!-- END GENERATED: links -->
