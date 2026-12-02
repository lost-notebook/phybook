---
tags: [rule, law]
---

# Expansion rate of a flat universe (Friedmann equation)

<!-- BEGIN GENERATED: facts -->
**Law**

```text
H**2 = 8 * pi * G * rho / 3
```

| Symbol | Meaning | Unit |
|---|---|---|
| `H` | Hubble parameter, the expansion rate | `1/s` |
| `G` | gravitational constant | `m^3/(kg*s^2)` |
| `rho` | total mass density, including the mass equivalent of radiation and dark energy | `kg/m^3` |

- **Conditions:** `G > 0`; `rho >= 0`
- **Assumes:** universe that is the same everywhere and in every direction; general relativity; space is flat
- **Doesn't apply to:** curved universes; small regions that aren't typical
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a flat universe, **how fast space expands depends only on how much it contains**. More matter and energy means faster expansion. This is the Friedmann equation with no curvature term; the general version has an extra term for curved space.

## Worked example

For a made-up density of `8.7 × 10⁻²⁷ kg/m³`, `H = √(8π × 6.674 × 10⁻¹¹ × 8.7 × 10⁻²⁷ / 3) = 2.2 × 10⁻¹⁸ /s`.

## When it works

Use it only if space is flat. For curved space, the general equation adds a curvature term. All forms of energy must be counted in the density.

## Common mistakes

- Using it for a curved universe.
- Leaving dark energy or radiation out of the density.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Expansion of the universe](../expansion_of_the_universe.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md), [Relativity](../../../../fields/field_relativity.md)
- **Related:** [Critical density of the universe](../critical_density/critical_density.md), [Hubble–Lemaître law](../hubble_law/hubble_law.md)

## Sources

- <https://ocw.mit.edu/courses/8-286-the-early-universe-fall-2013/b5efb8ea692fa31dec3e3263f97b2296_MIT8_286F13_q3review.pdf>: Friedmann equation for the expansion of the universe
<!-- END GENERATED: links -->
