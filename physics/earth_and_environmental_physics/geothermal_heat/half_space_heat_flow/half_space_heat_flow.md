---
tags: [rule, law]
---

# Heat flow from cooling ocean floor

<!-- BEGIN GENERATED: facts -->
**Law**

```text
q = k * (T_m - T_s) / sqrt(pi * kappa * t)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `q` | heat flowing out through each square metre of sea floor | `W/m^2` |
| `k` | thermal conductivity of the rock | `W/(m*K)` |
| `T_m` | temperature of the mantle | `K` |
| `T_s` | temperature at the sea floor | `K` |
| `kappa` | thermal diffusivity of the rock | `m^2/s` |
| `t` | age of the sea floor | `s` |

- **Conditions:** `k > 0`; `kappa > 0`; `t > 0`; `T_m >= T_s`
- **Assumes:** the plate cools only by conduction, straight up; rock properties are the same everywhere; no heat made inside the rock; the rock starts at the mantle temperature at the ridge
- **Doesn't apply to:** continents; very old ocean floor; very young floor near the ridge crest
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

New ocean floor forms hot at mid-ocean ridges and cools as it moves away. The heat flowing out **falls with the square root of its age**, so 4 times older floor loses heat half as fast. Cooling also makes the floor denser, so older ocean floor sits deeper.

## Worked example

Made-up ocean floor 10 million years old (`3.16 × 10¹⁴ s`) has `k = 3.0 W/(m·K)`, `kappa = 1.0 × 10⁻⁶ m²/s` and a temperature difference of 1300 K. Its heat flow is `q = 3.0 × 1300 / √(π × 1.0 × 10⁻⁶ × 3.16 × 10¹⁴) = 0.124 W/m²`.

## When it works

It comes from solving the heat equation for a cooling half-space, which isn't in the library yet, together with Fourier's law. The source says measured heat flow near the ridge crest is much lower than this model predicts. On very old floor, the heat flow levels off, and it doesn't apply to continents.

## Common mistakes

- Mixing up thermal conductivity `k` and thermal diffusivity `kappa`.
- Using the age in years without converting to seconds.
- Using it for continents or very old ocean floor.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Geothermal heat](../geothermal_heat.md)
- **Fields:** [Geophysics](../../../../fields/field_geophysics.md), [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Related:** [Fourier's law for a flat wall](../../../thermodynamics_and_heat_transfer/conduction/fourier_conduction/fourier_conduction.md)

## Sources

- <https://ocw.mit.edu/courses/12-201-essentials-of-geophysics-fall-2004/ch5.pdf>: Surface heat flow of a cooling half-space, falling as one over the square root of age
<!-- END GENERATED: links -->
