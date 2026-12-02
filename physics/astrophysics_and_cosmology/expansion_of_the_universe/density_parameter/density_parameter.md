---
tags: [rule, definition]
---

# Density parameter of the universe

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Omega = rho / rho_c
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Omega` | density parameter | none |
| `rho` | total mass density of the universe, including the mass equivalent of radiation and dark energy | `kg/m^3` |
| `rho_c` | critical mass density | `kg/m^3` |

- **Conditions:** `rho_c > 0`; `rho >= 0`
- **Assumes:** universe that is the same everywhere and in every direction
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The density parameter compares the real total density with the critical density. **`Omega = 1` means flat space**, more than 1 means space closes back on itself, and less than 1 means it is open.

## Worked example

If the made-up density is `4.4 × 10⁻²⁷ kg/m³` and the critical density is `8.7 × 10⁻²⁷ kg/m³`, then `Omega = 4.4 × 10⁻²⁷ / (8.7 × 10⁻²⁷) = 0.51`.

## When it works

Both densities must be the same kind, both mass or both energy, and at the same time.

## Common mistakes

- Comparing a density now with a critical density from another time.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Expansion of the universe](../expansion_of_the_universe.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Critical density of the universe](../critical_density/critical_density.md)

## Sources

- <https://ocw.mit.edu/courses/8-286-the-early-universe-fall-2013/b5efb8ea692fa31dec3e3263f97b2296_MIT8_286F13_q3review.pdf>: Density parameter as density over critical density
- <https://ocw.mit.edu/courses/8-286-the-early-universe-fall-2013/16163bd7e7d317ede49c779b99ca9f23_MIT8_286F13_q1review.pdf>: Critical mass density for a flat universe
<!-- END GENERATED: links -->
