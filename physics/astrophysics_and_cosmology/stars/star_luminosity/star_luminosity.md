---
tags: [rule, derived]
---

# Simple star luminosity

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Lum = 4 * pi * sigma * R**2 * T**4
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Lum` | power sent out as light and other radiation | `W` |
| `sigma` | Stefan–Boltzmann constant | `W/(m^2*K^4)` |
| `R` | star's radius | `m` |
| `T` | effective surface temperature | `K` |

- **Conditions:** `sigma > 0`; `R > 0`; `T > 0`
- **Assumes:** round star with one effective surface temperature
- **Doesn't apply to:** power carried by particles from a star
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A star's light depends strongly on its temperature and size. Lean uses the area of a sphere and treats the star as an ideal surface at its **effective temperature**.

## Worked example

For the Sun, with `R ≈ 6.96 × 10⁸ m` and `T ≈ 5772 K`, the result is `4π × 5.67 × 10⁻⁸ × (6.96 × 10⁸)² × 5772⁴ ≈ 3.8 × 10²⁶ W`.

## When it works

Real stars don't have one exact surface temperature. If a star is round, effective temperature is chosen to match its total light. This doesn't include particles the star sends out.

## Common mistakes

- Treating effective temperature as the temperature at every point.
- Using the star's centre temperature.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Stars](../stars.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Builds on:** [Stefan–Boltzmann law](../../../thermodynamics_and_heat_transfer/thermal_radiation/stefan_boltzmann_law/stefan_boltzmann_law.md)
- **Related:** [Simple planet temperature](../../../earth_and_environmental_physics/climate_and_energy_balance/planet_temperature/planet_temperature.md), [Red giant luminosity and core growth](../../stellar_evolution/red_giant_core_growth/red_giant_core_growth.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/1-6-mechanisms-of-heat-transfer>: The Stefan–Boltzmann law
<!-- END GENERATED: links -->
