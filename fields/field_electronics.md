---
tags: [field]
---

# Electronics

<!-- BEGIN GENERATED: links -->
**Priority:** essential · **Order:** 10 of 42

## Rules

### [Thermodynamics and heat transfer](../physics/thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Thermal resistance](../physics/thermodynamics_and_heat_transfer/conduction/thermal_resistance/thermal_resistance.md) | `R_t = dT / q` | Definition | Stated, not proved |
| [Thermal resistances in series](../physics/thermodynamics_and_heat_transfer/conduction/series_thermal_resistance/series_thermal_resistance.md) | `R_total = R_1 + R_2` | Derived formula | Proved from its stated assumptions |

### [Electromagnetism](../physics/electromagnetism/electromagnetism.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [AC impedance of a series RLC circuit](../physics/electromagnetism/circuits/rlc_impedance/rlc_impedance.md) | `Z = sqrt(R**2 + (omega * L - 1 / (omega * C))**2)` | Derived formula | Proved from its stated assumptions |
| [Battery voltage under load](../physics/electromagnetism/batteries/battery_terminal_voltage/battery_terminal_voltage.md) | `V = emf - i * r` | Experimental formula | Stated, not proved |
| [Capacitance](../physics/electromagnetism/electrostatics/capacitance/capacitance.md) | `C = Q / V` | Definition | Stated, not proved |
| [DC motor torque](../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md) | `tau = K_t * i` | Experimental formula | Stated, not proved |
| [DC motor voltage at steady current](../physics/electromagnetism/electric_motors/motor_voltage_balance/motor_voltage_balance.md) | `V = i * R + E_b` | Derived formula | Proved from its stated assumptions |
| [Electric current](../physics/electromagnetism/circuits/electric_current/electric_current.md) | `i = dQ / dt` | Definition | Stated, not proved |
| [Electrical power](../physics/electromagnetism/circuits/electrical_power/electrical_power.md) | `P = V * i` | Definition | Stated, not proved |
| [Energy stored in a capacitor](../physics/electromagnetism/electrostatics/capacitor_energy/capacitor_energy.md) | `U = C * V**2 / 2` | Derived formula | Proved from its stated assumptions |
| [Energy stored in an inductor](../physics/electromagnetism/induction/inductor_energy/inductor_energy.md) | `U = L * i**2 / 2` | Derived formula | Proved from its stated assumptions |
| [Ideal diode equation](../physics/electromagnetism/electronics/diode_equation/diode_equation.md) | `I = I_0 * (exp(e_q * V / (k_B * T)) - 1)` | Experimental formula | Stated, not proved |
| [Ideal transformer](../physics/electromagnetism/induction/transformer/transformer.md) | `V_s / V_p = N_s / N_p` | Derived formula | Proved from its stated assumptions |
| [Inductance](../physics/electromagnetism/induction/inductance/inductance.md) | `V = L * di_dt` | Definition | Stated, not proved |
| [Kirchhoff's current law](../physics/electromagnetism/circuits/kirchhoff_current_law/kirchhoff_current_law.md) | `sum of all currents into a junction = 0` | Law | Stated, not proved |
| [Kirchhoff's voltage law](../physics/electromagnetism/circuits/kirchhoff_voltage_law/kirchhoff_voltage_law.md) | `sum of all voltage rises around a loop = 0` | Law | Stated, not proved |
| [MOSFET current in saturation](../physics/electromagnetism/electronics/mosfet_saturation/mosfet_saturation.md) | `i_D = K * (v_GS - V_T)**2 / 2` | Experimental formula | Stated, not proved |
| [Motor back-EMF](../physics/electromagnetism/electric_motors/motor_back_emf/motor_back_emf.md) | `E_b = K_t * omega` | Derived formula | Proved from its stated assumptions |
| [Motor shaft torque](../physics/electromagnetism/electric_motors/motor_shaft_torque/motor_shaft_torque.md) | `tau_s = tau - tau_f` | Experimental formula | Stated, not proved |
| [Non-inverting op-amp](../physics/electromagnetism/electronics/op_amp_gain/op_amp_gain.md) | `V_out = V_in * (R_1 + R_2) / R_2` | Derived formula | Proved from its stated assumptions |
| [Ohm's law](../physics/electromagnetism/circuits/ohms_law/ohms_law.md) | `V = i * R` | Experimental formula | Stated, not proved |
| [Parallel-plate capacitor](../physics/electromagnetism/electrostatics/parallel_plate_capacitor/parallel_plate_capacitor.md) | `C = eps * A / d` | Derived formula | Proved from its stated assumptions |
| [RC circuit charging](../physics/electromagnetism/circuits/rc_charging/rc_charging.md) | `v = V_0 * (1 - exp(-t / (R * C)))` | Derived formula | Proved from its stated assumptions |
| [Resistive heating](../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md) | `P = i**2 * R` | Derived formula | Proved from its stated assumptions |
| [Resistors in parallel](../physics/electromagnetism/circuits/parallel_resistors/parallel_resistors.md) | `1 / R_eq = 1 / R_1 + 1 / R_2` | Derived formula | Proved from its stated assumptions |
| [Resistors in series](../physics/electromagnetism/circuits/series_resistors/series_resistors.md) | `R_eq = R_1 + R_2` | Derived formula | Proved from its stated assumptions |
| [RL circuit switching on](../physics/electromagnetism/circuits/rl_current/rl_current.md) | `i = (V_0 / R) * (1 - exp(-t * R / L))` | Derived formula | Proved from its stated assumptions |
| [RLC resonance](../physics/electromagnetism/circuits/rlc_resonance/rlc_resonance.md) | `omega_0 = 1 / sqrt(L * C)` | Derived formula | Proved from its stated assumptions |
| [Voltage](../physics/electromagnetism/electrostatics/voltage/voltage.md) | `V_ab = W_ab / q` | Definition | Stated, not proved |
| [Voltage divider](../physics/electromagnetism/circuits/voltage_divider/voltage_divider.md) | `V_out = V_in * R_2 / (R_1 + R_2)` | Derived formula | Proved from its stated assumptions |

### [Optics](../physics/optics/optics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Approximate LED wavelength](../physics/optics/light_sources_and_detectors/led_wavelength/led_wavelength.md) | `lam = h * c_0 / E_g` | Derived formula | Proved from its stated assumptions |
| [Photodiode response](../physics/optics/light_sources_and_detectors/photodiode_response/photodiode_response.md) | `R_p = eta_q * e * lam / (h * c_0)` | Derived formula | Proved from its stated assumptions |

### [Condensed matter](../physics/condensed_matter/condensed_matter.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Built-in voltage of a p–n junction](../physics/condensed_matter/semiconductors/built_in_voltage/built_in_voltage.md) | `V_bi = (k_B * T / q) * log(N_A * N_D / n_i**2)` | Derived formula | Proved from its stated assumptions |
| [Carriers in an n-type semiconductor](../physics/condensed_matter/semiconductors/doped_carriers/doped_carriers.md) | `n = N_D; p = n_i**2 / N_D` | Derived formula | Proved from its stated assumptions |
| [Conductance of a perfect nanowire](../physics/condensed_matter/nanoscale_physics/conductance_quantum/conductance_quantum.md) | `G = 2 * e**2 * M / h` | Law | Stated, not proved |

## Objects

- [Battery-powered LED light](../objects/led_light/led_light.md)
- [Motor](../objects/motor/motor.md)
- [Ionisation smoke detector](../objects/smoke_detector/smoke_detector.md)
- [Silicon solar cell](../objects/solar_cell/solar_cell.md)
<!-- END GENERATED: links -->
