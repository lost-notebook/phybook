---
tags: [rule, derived]
---

# Vapour pressure and temperature (Clausius–Clapeyron)

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
e_2 = e_1 * exp((L_m / R) * (1 / T_1 - 1 / T_2))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `e_2` | saturation vapour pressure at T_2 | `Pa` |
| `e_1` | saturation vapour pressure at T_1 | `Pa` |
| `L_m` | latent heat for one mole | `J/mol` |
| `R` | gas constant | `J/(mol*K)` |
| `T_1` | first absolute temperature | `K` |
| `T_2` | second absolute temperature | `K` |

- **Conditions:** `e_1 > 0`; `L_m > 0`; `R > 0`; `T_1 > 0`; `T_2 > 0`
- **Assumes:** liquid and vapour are in equilibrium; vapour is an ideal gas; liquid volume is small compared with the vapour; constant latent heat
- **Doesn't apply to:** near the critical point; large temperature ranges
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Saturation vapour pressure rises quickly with temperature. With `u = 1/T`, the ideal-gas form of the Clausius–Clapeyron equation becomes `de/du = −(L_m/R)e`. Lean uses calculus to solve it.

## Worked example

Water's saturation vapour pressure is about 2340 Pa at 293 K, and `L_m ≈ 44 000 J/mol`. At 303 K, this estimates `2340 × e^((44000 / 8.314) × (1 / 293 − 1 / 303)) ≈ 4250 Pa`.

## When it works

Use it over a small temperature range. Latent heat changes with temperature. It becomes inaccurate close to the critical point, where liquid and gas become alike.

## Common mistakes

- Using Celsius instead of kelvin.
- Using latent heat per kilogram with the molar gas constant.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Weather](../weather.md)
- **Also in:** [Thermodynamics and heat transfer](../../../thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)
- **Fields:** [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Related:** [Relative humidity](../relative_humidity/relative_humidity.md), [Latent heat](../../../thermodynamics_and_heat_transfer/phase_changes/latent_heat/latent_heat.md), [Cooling rate of rising saturated air](../../atmosphere/moist_lapse_rate/moist_lapse_rate.md), [Pressure and temperature at a phase change](../../../statistical_mechanics/phase_transitions/phase_boundary_slope/phase_boundary_slope.md)
- **Situations:** [Rain cloud: Forming in rising air](../../../../objects/rain_cloud/situations/rain_cloud_forming.md)
- **Objects:** [Rain cloud](../../../../objects/rain_cloud/rain_cloud.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node64.html>: The Clausius–Clapeyron equation
<!-- END GENERATED: links -->
