---
tags: [field]
---

# Heat Transfer

<!-- BEGIN GENERATED: links -->
**Priority:** essential · **Order:** 8 of 42

## Rules

### [Materials and solid mechanics](../physics/materials_and_solid_mechanics/materials_and_solid_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Thermal expansion](../physics/materials_and_solid_mechanics/thermal_expansion/linear_thermal_expansion/linear_thermal_expansion.md) | `dL = alpha * L_0 * dT` | Experimental formula | Stated, not proved |

### [Thermodynamics and heat transfer](../physics/thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Biot number](../physics/thermodynamics_and_heat_transfer/convection/biot_number/biot_number.md) | `Bi = h * L_c / k_s` | Definition | Stated, not proved |
| [Celsius to kelvin](../physics/thermodynamics_and_heat_transfer/temperature/celsius_to_kelvin/celsius_to_kelvin.md) | `T_K = T_C + 273.15` | Definition | Stated, not proved |
| [Convection (Newton's law of cooling)](../physics/thermodynamics_and_heat_transfer/convection/newton_convection/newton_convection.md) | `q = h * A * (T_s - T_f)` | Experimental formula | Stated, not proved |
| [Cooling over time](../physics/thermodynamics_and_heat_transfer/convection/newton_cooling/newton_cooling.md) | `T = T_f + (T_0 - T_f) * exp(-t * h * A / (m * c))` | Derived formula | Proved from its stated assumptions |
| [Fourier's law for a flat wall](../physics/thermodynamics_and_heat_transfer/conduction/fourier_conduction/fourier_conduction.md) | `q = k * A * (T_1 - T_2) / L` | Experimental formula | Stated, not proved |
| [Heat exchanger](../physics/thermodynamics_and_heat_transfer/convection/heat_exchanger_rate/heat_exchanger_rate.md) | `q = U * A * dT_lm` | Experimental formula | Stated, not proved |
| [Heat needed to change temperature](../physics/thermodynamics_and_heat_transfer/temperature/specific_heat/specific_heat.md) | `Q = m * c * dT` | Experimental formula | Stated, not proved |
| [Latent heat](../physics/thermodynamics_and_heat_transfer/phase_changes/latent_heat/latent_heat.md) | `Q = m * L` | Experimental formula | Stated, not proved |
| [Log-mean temperature difference](../physics/thermodynamics_and_heat_transfer/convection/log_mean_temperature/log_mean_temperature.md) | `dT_lm = (dT_1 - dT_2) / log(dT_1 / dT_2)` | Definition | Stated, not proved |
| [Net heat radiation to the surroundings](../physics/thermodynamics_and_heat_transfer/thermal_radiation/net_radiation/net_radiation.md) | `P_net = e * sigma * A * (T**4 - T_s**4)` | Derived formula | Proved from its stated assumptions |
| [Stefan–Boltzmann law](../physics/thermodynamics_and_heat_transfer/thermal_radiation/stefan_boltzmann_law/stefan_boltzmann_law.md) | `P = e * sigma * A * T**4` | Law | Stated, not proved |
| [Thermal resistance](../physics/thermodynamics_and_heat_transfer/conduction/thermal_resistance/thermal_resistance.md) | `R_t = dT / q` | Definition | Stated, not proved |
| [Thermal resistance of a flat wall](../physics/thermodynamics_and_heat_transfer/conduction/wall_thermal_resistance/wall_thermal_resistance.md) | `R_t = L / (k * A)` | Derived formula | Proved from its stated assumptions |
| [Thermal resistances in series](../physics/thermodynamics_and_heat_transfer/conduction/series_thermal_resistance/series_thermal_resistance.md) | `R_total = R_1 + R_2` | Derived formula | Proved from its stated assumptions |
| [Wien's displacement law](../physics/thermodynamics_and_heat_transfer/thermal_radiation/wien_law/wien_law.md) | `lam_max = b_w / T` | Law | Stated, not proved |

### [Electromagnetism](../physics/electromagnetism/electromagnetism.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Resistive heating](../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md) | `P = i**2 * R` | Derived formula | Proved from its stated assumptions |

### [Earth and environmental physics](../physics/earth_and_environmental_physics/earth_and_environmental_physics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Heat flow from cooling ocean floor](../physics/earth_and_environmental_physics/geothermal_heat/half_space_heat_flow/half_space_heat_flow.md) | `q = k * (T_m - T_s) / sqrt(pi * kappa * t)` | Law | Stated, not proved |
| [Simple planet temperature](../physics/earth_and_environmental_physics/climate_and_energy_balance/planet_temperature/planet_temperature.md) | `T_e = (S_0 * (1 - a) / (4 * sigma))**(1/4)` | Derived formula | Proved from its stated assumptions |

## Objects

- [Cup of tea](../objects/cup_of_tea/cup_of_tea.md)
- [Gas stove](../objects/gas_stove/gas_stove.md)
- [Refrigerator](../objects/refrigerator/refrigerator.md)
<!-- END GENERATED: links -->
