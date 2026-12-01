---
tags: [rule, law]
---

# Wien's displacement law

<!-- BEGIN GENERATED: facts -->
**Law**

```text
lam_max = b_w / T
```

| Symbol | Meaning | Unit |
|---|---|---|
| `lam_max` | peak wavelength, when plotted by wavelength | `m` |
| `b_w` | Wien's displacement constant, about 2.898 × 10⁻³ m·K | `m*K` |
| `T` | absolute temperature | `K` |

- **Conditions:** `b_w > 0`; `T > 0`
- **Assumes:** ideal black surface; peak is found from intensity for each unit of wavelength
- **Doesn't apply to:** peaks in graphs using frequency
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Hotter surfaces give off radiation that peaks at shorter wavelengths. This helps explain why **hotter stars tend to look bluer**.

## Worked example

At 5772 K, the peak is about `2.898 × 10⁻³ / 5772 ≈ 5.0 × 10⁻⁷ m`.

## When it works

A graph using frequency instead of wavelength has its peak at a different place. Real surfaces don't all behave like ideal black surfaces.

## Common mistakes

- Converting the wavelength peak to frequency and expecting the same peak.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Thermal radiation](../thermal_radiation.md)
- **Also in:** [Astrophysics and cosmology](../../../astrophysics_and_cosmology/astrophysics_and_cosmology.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md), [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Related:** [Stefan–Boltzmann law](../stefan_boltzmann_law/stefan_boltzmann_law.md), [Past temperature of the cosmic background](../../../astrophysics_and_cosmology/early_universe/background_temperature/background_temperature.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/6-1-blackbody-radiation>: Wien's displacement law
<!-- END GENERATED: links -->
