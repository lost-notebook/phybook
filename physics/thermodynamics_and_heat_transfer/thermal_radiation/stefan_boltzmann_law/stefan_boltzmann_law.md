---
tags: [rule, law]
---

# Stefan–Boltzmann law

<!-- BEGIN GENERATED: facts -->
**Law**

```text
P = e * sigma * A * T**4
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | heat radiated by the surface | `W` |
| `e` | emissivity of the surface, from 0 to 1 | none |
| `sigma` | Stefan–Boltzmann constant | `W/(m^2*K^4)` |
| `A` | surface area | `m^2` |
| `T` | absolute surface temperature | `K` |

- **Conditions:** `e >= 0`; `e <= 1`; `sigma > 0`; `A > 0`; `T > 0`
- **Assumes:** the surface is at one temperature; e is the surface's average over all directions and wavelengths at this temperature
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Every surface above absolute zero radiates heat. Doubling its absolute temperature gives **16 times** the radiation if its emissivity stays the same. The constant is `σ ≈ 5.67 × 10⁻⁸ W/(m²·K⁴)`. Emissivity is measured: an ideal black surface has a value of 1, and shiny metal is usually much lower.

## Worked example

A 1.0 m² surface at 300 K has `e = 0.90` (made-up values). It radiates `0.90 × 5.67 × 10⁻⁸ × 1.0 × 300⁴ ≈ 413 W`.

## When it works

This is only the heat radiated **by** the surface. It also absorbs radiation from its surroundings. For the overall heat flow, use the net radiation rule.

## Common mistakes

- Using Celsius instead of kelvin.
- Treating this as the overall heat loss.
- Judging emissivity only by an object's visible colour.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Thermal radiation](../thermal_radiation.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Used to derive:** [Simple star luminosity](../../../astrophysics_and_cosmology/stars/star_luminosity/star_luminosity.md), [Simple planet temperature](../../../earth_and_environmental_physics/climate_and_energy_balance/planet_temperature/planet_temperature.md), [Net heat radiation to the surroundings](../net_radiation/net_radiation.md)
- **Related:** [Celsius to kelvin](../../temperature/celsius_to_kelvin/celsius_to_kelvin.md), [One-layer greenhouse model](../../../earth_and_environmental_physics/climate_and_energy_balance/simple_greenhouse/simple_greenhouse.md), [Wien's displacement law](../wien_law/wien_law.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node134.html>: Radiation from an ideal (black) surface
- <https://openstax.org/books/university-physics-volume-2/pages/1-6-mechanisms-of-heat-transfer>: The Stefan–Boltzmann law and emissivity
<!-- END GENERATED: links -->
