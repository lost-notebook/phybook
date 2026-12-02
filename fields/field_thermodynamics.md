---
tags: [field]
---

# Thermodynamics

<!-- BEGIN GENERATED: links -->
**Priority:** essential · **Order:** 7 of 42

## Rules

### [Thermodynamics and heat transfer](../physics/thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Carnot limit for a refrigerator](../physics/thermodynamics_and_heat_transfer/heat_engines/refrigerator_limit/refrigerator_limit.md) | `COP <= T_c / (T_h - T_c)` | Derived formula | Proved from its stated assumptions |
| [Carnot limit on efficiency](../physics/thermodynamics_and_heat_transfer/heat_engines/carnot_limit/carnot_limit.md) | `e <= 1 - T_c / T_h` | Derived formula | Proved from its stated assumptions |
| [Celsius to kelvin](../physics/thermodynamics_and_heat_transfer/temperature/celsius_to_kelvin/celsius_to_kelvin.md) | `T_K = T_C + 273.15` | Definition | Stated, not proved |
| [Entropy change at constant temperature](../physics/thermodynamics_and_heat_transfer/entropy/entropy_change/entropy_change.md) | `dS = Q / T` | Definition | Stated, not proved |
| [Extra internal energy in compressed gas](../physics/thermodynamics_and_heat_transfer/gases/compressed_gas_energy/compressed_gas_energy.md) | `E_x = (p_1 - p_0) * V / (gamma - 1)` | Derived formula | Proved from its stated assumptions |
| [First law of thermodynamics](../physics/thermodynamics_and_heat_transfer/laws_of_thermodynamics/first_law_thermodynamics/first_law_thermodynamics.md) | `dU = Q - W` | Law | Stated, not proved |
| [Heat engine efficiency](../physics/thermodynamics_and_heat_transfer/heat_engines/engine_efficiency/engine_efficiency.md) | `e = W / Q_h` | Definition | Stated, not proved |
| [Heat engine energy balance](../physics/thermodynamics_and_heat_transfer/heat_engines/heat_engine_balance/heat_engine_balance.md) | `W = Q_h - Q_c` | Derived formula | Proved from its stated assumptions |
| [Heat from burning fuel](../physics/thermodynamics_and_heat_transfer/combustion/combustion_heat/combustion_heat.md) | `Q = m_f * q_f` | Experimental formula | Stated, not proved |
| [Heat needed to change temperature](../physics/thermodynamics_and_heat_transfer/temperature/specific_heat/specific_heat.md) | `Q = m * c * dT` | Experimental formula | Stated, not proved |
| [Ideal gas law](../physics/thermodynamics_and_heat_transfer/gases/ideal_gas_law/ideal_gas_law.md) | `p * V = n * R * T` | Experimental formula | Stated, not proved |
| [Ideal gas with no heat transfer](../physics/thermodynamics_and_heat_transfer/gases/adiabatic_process/adiabatic_process.md) | `p_1 * V_1**gamma = p_2 * V_2**gamma` | Derived formula | Proved from its stated assumptions |
| [Latent heat](../physics/thermodynamics_and_heat_transfer/phase_changes/latent_heat/latent_heat.md) | `Q = m * L` | Experimental formula | Stated, not proved |
| [Refrigerator energy balance](../physics/thermodynamics_and_heat_transfer/heat_engines/refrigerator_balance/refrigerator_balance.md) | `Q_h = Q_c + W` | Derived formula | Proved from its stated assumptions |
| [Refrigerator performance (COP)](../physics/thermodynamics_and_heat_transfer/heat_engines/refrigerator_performance/refrigerator_performance.md) | `COP = Q_c / W` | Definition | Stated, not proved |
| [Second law of thermodynamics](../physics/thermodynamics_and_heat_transfer/laws_of_thermodynamics/second_law_thermodynamics/second_law_thermodynamics.md) | `dS_total >= 0` | Law | Stated, not proved |
| [Work by a gas at constant pressure](../physics/thermodynamics_and_heat_transfer/gases/constant_pressure_work/constant_pressure_work.md) | `W = p * dV` | Derived formula | Proved from its stated assumptions |
| [Work by a gas at constant temperature](../physics/thermodynamics_and_heat_transfer/gases/isothermal_work/isothermal_work.md) | `W = n * R * T * log(V_2 / V_1)` | Derived formula | Proved from its stated assumptions |
| [Zeroth law of thermodynamics](../physics/thermodynamics_and_heat_transfer/laws_of_thermodynamics/zeroth_law/zeroth_law.md) | `if A and C are in thermal equilibrium, and B and C are too, then A and B are in thermal equilibrium` | Law | Stated, not proved |

### [Statistical mechanics](../physics/statistical_mechanics/statistical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Boltzmann probability ratio](../physics/statistical_mechanics/ensembles/boltzmann_ratio/boltzmann_ratio.md) | `P_2 / P_1 = exp(-(E_2 - E_1) / (k_B * T))` | Law | Stated, not proved |
| [Boltzmann's entropy formula](../physics/statistical_mechanics/microstates/boltzmann_entropy/boltzmann_entropy.md) | `S = k_B * log(W_m)` | Law | Stated, not proved |
| [Gas pressure from moving molecules](../physics/statistical_mechanics/kinetic_theory/kinetic_gas_pressure/kinetic_gas_pressure.md) | `p * V = N * m * v2 / 3` | Derived formula | Proved from its stated assumptions |
| [Molecular kinetic energy and temperature](../physics/statistical_mechanics/kinetic_theory/molecular_energy/molecular_energy.md) | `K_av = 3 * k_B * T / 2` | Derived formula | Proved from its stated assumptions |
| [Pressure and temperature at a phase change](../physics/statistical_mechanics/phase_transitions/phase_boundary_slope/phase_boundary_slope.md) | `dp_dT = L_m / (T * dV_m)` | Derived formula | Proved from its stated assumptions |
| [Root-mean-square speed of gas molecules](../physics/statistical_mechanics/kinetic_theory/rms_molecular_speed/rms_molecular_speed.md) | `v_rms = sqrt(3 * k_B * T / m)` | Derived formula | Proved from its stated assumptions |

### [Condensed matter](../physics/condensed_matter/condensed_matter.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Osmotic pressure of a dilute solution](../physics/condensed_matter/soft_matter/osmotic_pressure/osmotic_pressure.md) | `P_os = c * R * T` | Law | Stated, not proved |

### [Earth and environmental physics](../physics/earth_and_environmental_physics/earth_and_environmental_physics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Cooling of rising dry air](../physics/earth_and_environmental_physics/atmosphere/dry_lapse_rate/dry_lapse_rate.md) | `Gam = g / c_p` | Derived formula | Proved from its stated assumptions |
| [Cooling rate of rising saturated air](../physics/earth_and_environmental_physics/atmosphere/moist_lapse_rate/moist_lapse_rate.md) | `Gam_m = (g / c_p) * (1 + L * q_s / (R_d * T)) / (1 + gam)` | Derived formula | Proved from its stated assumptions |
| [Vapour pressure and temperature (Clausius–Clapeyron)](../physics/earth_and_environmental_physics/weather/clausius_clapeyron/clausius_clapeyron.md) | `e_2 = e_1 * exp((L_m / R) * (1 / T_1 - 1 / T_2))` | Derived formula | Proved from its stated assumptions |

## Objects

- [Bursting balloon](../objects/bursting_balloon/bursting_balloon.md)
- [Cup of tea](../objects/cup_of_tea/cup_of_tea.md)
- [Rain cloud](../objects/rain_cloud/rain_cloud.md)
- [Refrigerator](../objects/refrigerator/refrigerator.md)
<!-- END GENERATED: links -->
