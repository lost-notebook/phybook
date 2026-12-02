---
tags: [field]
---

# Propulsion Physics

<!-- BEGIN GENERATED: links -->
**Priority:** high · **Order:** 22 of 42

## Rules

### [Classical mechanics](../physics/classical_mechanics/classical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Angular speed from turns per second](../physics/classical_mechanics/rotational_motion/spin_rate/spin_rate.md) | `omega = 2 * pi * n` | Definition | Stated, not proved |
| [Rotational power](../physics/classical_mechanics/rotational_motion/rotational_power/rotational_power.md) | `P = tau * omega` | Definition | Stated, not proved |

### [Fluid dynamics](../physics/fluid_dynamics/fluid_dynamics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Far wake speed in hover](../physics/fluid_dynamics/rotor_momentum_theory/far_wake_speed/far_wake_speed.md) | `w = 2 * v_i` | Derived formula | Proved from its stated assumptions |
| [General thrust equation](../physics/fluid_dynamics/jet_and_rocket_propulsion/general_thrust/general_thrust.md) | `F = m_e * v_e - m_i * v_0 + (p_e - p_0) * A_e` | Law | Stated, not proved |
| [Ideal hover air speed](../physics/fluid_dynamics/rotor_momentum_theory/hover_air_speed/hover_air_speed.md) | `v_i = sqrt(T / (2 * rho * A))` | Derived formula | Proved from its stated assumptions |
| [Ideal hover power](../physics/fluid_dynamics/rotor_momentum_theory/ideal_hover_power/ideal_hover_power.md) | `P = T * sqrt(T / (2 * rho * A))` | Derived formula | Proved from its stated assumptions |
| [Ideal hover thrust](../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md) | `T = 2 * rho * A * v_i**2` | Derived formula | Proved from its stated assumptions |
| [Ideal rocket equation](../physics/fluid_dynamics/jet_and_rocket_propulsion/rocket_equation/rocket_equation.md) | `dv = v_eq * log(m_0 / m_1)` | Derived formula | Proved from its stated assumptions |
| [Ideal rotor power](../physics/fluid_dynamics/rotor_momentum_theory/rotor_disk_power/rotor_disk_power.md) | `P = T * v_i` | Definition | Stated, not proved |
| [Mass flow rate](../physics/fluid_dynamics/fluid_flow/mass_flow_rate/mass_flow_rate.md) | `m_dot = rho * A * v` | Definition | Stated, not proved |
| [Propeller advance ratio](../physics/fluid_dynamics/propellers/advance_ratio/advance_ratio.md) | `J_p = v / (n * D)` | Definition | Stated, not proved |
| [Propeller disk area](../physics/fluid_dynamics/propellers/propeller_disk_area/propeller_disk_area.md) | `A = pi * D**2 / 4` | Definition | Stated, not proved |
| [Propeller efficiency](../physics/fluid_dynamics/propellers/propeller_efficiency/propeller_efficiency.md) | `eta = J_p * C_T / (2 * pi * C_Q)` | Derived formula | Proved from its stated assumptions |
| [Propeller thrust](../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) | `T = C_T * rho * n**2 * D**4` | Experimental formula | Stated, not proved |
| [Propeller torque](../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | `Q = C_Q * rho * n**2 * D**5` | Experimental formula | Stated, not proved |
| [Propulsive efficiency](../physics/fluid_dynamics/jet_and_rocket_propulsion/propulsive_efficiency/propulsive_efficiency.md) | `eta_p = 2 / (1 + v_e / v_0)` | Derived formula | Proved from its stated assumptions |
| [Rotor airflow on the body](../physics/fluid_dynamics/drag/airflow_on_body/airflow_on_body.md) | `F_b = C_b * rho * A_s * v_b**2 / 2` | Experimental formula | Stated, not proved |
| [Rotor energy balance](../physics/fluid_dynamics/rotor_momentum_theory/rotor_energy_balance/rotor_energy_balance.md) | `T * v_i = m_dot * w**2 / 2` | Law | Stated, not proved |
| [Rotor figure of merit](../physics/fluid_dynamics/rotor_momentum_theory/figure_of_merit/figure_of_merit.md) | `FM = P_i / P_s` | Definition | Stated, not proved |
| [Rotor ground effect (Cheeseman–Bennett)](../physics/fluid_dynamics/propellers/ground_effect/ground_effect.md) | `T_g = T / (1 - (R / (4 * z))**2)` | Experimental formula | Stated, not proved |
| [Rotor momentum balance](../physics/fluid_dynamics/rotor_momentum_theory/rotor_momentum_balance/rotor_momentum_balance.md) | `T = m_dot * w` | Law | Stated, not proved |
| [Specific impulse](../physics/fluid_dynamics/jet_and_rocket_propulsion/specific_impulse/specific_impulse.md) | `I_sp = F / (m_p * g_0)` | Definition | Stated, not proved |
| [Thrust-specific fuel consumption](../physics/fluid_dynamics/jet_and_rocket_propulsion/thrust_specific_fuel/thrust_specific_fuel.md) | `TSFC = m_f / F` | Definition | Stated, not proved |

## Objects

- [Drone with four propellers](../objects/drone/drone.md)
- [Motor with propeller](../objects/motor_with_propeller/motor_with_propeller.md)
- [Propeller](../objects/propeller/propeller.md)
<!-- END GENERATED: links -->
