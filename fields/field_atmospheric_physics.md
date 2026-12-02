---
tags: [field]
---

# Atmospheric Physics

<!-- BEGIN GENERATED: links -->
**Priority:** medium · **Order:** 25 of 42

## Rules

### [Classical mechanics](../physics/classical_mechanics/classical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Lorenz equations](../physics/classical_mechanics/nonlinear_dynamics_and_chaos/lorenz_equations/lorenz_equations.md) | `dX_dt = -P * X + P * Y; dY_dt = -Y + r * X - X * Z; dZ_dt = -b * Z + X * Y` | Law | Stated, not proved |

### [Waves and acoustics](../physics/waves_and_acoustics/waves_and_acoustics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Speed of sound in a gas](../physics/waves_and_acoustics/sound/gas_sound_speed/gas_sound_speed.md) | `c = sqrt(gamma * R * T / M)` | Derived formula | Proved from its stated assumptions |

### [Earth and environmental physics](../physics/earth_and_environmental_physics/earth_and_environmental_physics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Air pressure with height (constant temperature)](../physics/earth_and_environmental_physics/atmosphere/barometric_formula/barometric_formula.md) | `p = p_0 * exp(-M * g * h / (R * T))` | Derived formula | Proved from its stated assumptions |
| [Cooling of rising dry air](../physics/earth_and_environmental_physics/atmosphere/dry_lapse_rate/dry_lapse_rate.md) | `Gam = g / c_p` | Derived formula | Proved from its stated assumptions |
| [Cooling rate of rising saturated air](../physics/earth_and_environmental_physics/atmosphere/moist_lapse_rate/moist_lapse_rate.md) | `Gam_m = (g / c_p) * (1 + L * q_s / (R_d * T)) / (1 + gam)` | Derived formula | Proved from its stated assumptions |
| [Coriolis acceleration](../physics/earth_and_environmental_physics/weather/coriolis_parameter/coriolis_parameter.md) | `f_c = 2 * Omega * sin(phi); a_c = f_c * v` | Law | Stated, not proved |
| [Geostrophic wind](../physics/earth_and_environmental_physics/weather/geostrophic_wind/geostrophic_wind.md) | `v_g = G_p / (rho * abs(f_c))` | Derived formula | Proved from its stated assumptions |
| [Potential temperature](../physics/earth_and_environmental_physics/atmosphere/potential_temperature/potential_temperature.md) | `theta = T * (p_0 / p)**kap` | Definition | Stated, not proved |
| [Relative humidity](../physics/earth_and_environmental_physics/weather/relative_humidity/relative_humidity.md) | `RH = e / e_s` | Definition | Stated, not proved |
| [Vapour pressure and temperature (Clausius–Clapeyron)](../physics/earth_and_environmental_physics/weather/clausius_clapeyron/clausius_clapeyron.md) | `e_2 = e_1 * exp((L_m / R) * (1 / T_1 - 1 / T_2))` | Derived formula | Proved from its stated assumptions |

## Objects

- [Rain cloud](../objects/rain_cloud/rain_cloud.md)
<!-- END GENERATED: links -->
