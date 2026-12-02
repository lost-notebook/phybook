---
tags: [rule, experimental]
---

# Hubble–Lemaître law

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
v_h = H_0 * d
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_h` | recession speed | `m/s` |
| `H_0` | present expansion rate | `1/s` |
| `d` | present proper distance | `m` |

- **Conditions:** `H_0 > 0`; `d >= 0`
- **Assumes:** universe is nearly the same in every direction on very large scales; distance means proper distance now; local motion is handled separately
- **Doesn't apply to:** objects within galaxies; large redshifts without a universe model
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

On very large scales, the space between distant galaxies is expanding. The same universe-wide expansion looks similar from each galaxy, so **there's no special centre**.

## Worked example

If `H_0 = 2.3 × 10⁻¹⁸` per second and `d = 1.0 × 10²⁴ m`, the recession speed is `2.3 × 10⁻¹⁸ × 1.0 × 10²⁴ = 2.3 × 10⁶ m/s` (approximate values).

## When it works

The expansion rate must be measured and changes over time. Using redshift as speed divided by light speed works only for nearby galaxies. Nearby galaxies' own motion can be larger than this expansion.

## Common mistakes

- Thinking the universe expands from one centre.
- Treating large redshifts as ordinary speeds divided by the speed of light.
- Using it inside a galaxy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Expansion of the universe](../expansion_of_the_universe.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Cosmological redshift](../cosmological_redshift/cosmological_redshift.md), [Critical density of the universe](../critical_density/critical_density.md), [Expansion rate of a flat universe (Friedmann equation)](../friedmann_flat/friedmann_flat.md), [Hubble time](../hubble_time/hubble_time.md), [Redshift from the expansion of space](../scale_factor_redshift/scale_factor_redshift.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/11-6-the-big-bang>: Hubble's law and the expanding universe
<!-- END GENERATED: links -->
