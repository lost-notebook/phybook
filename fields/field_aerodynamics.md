---
tags: [field]
---

# Aerodynamics

<!-- BEGIN GENERATED: links -->
**Priority:** essential · **Order:** 6 of 37

## Rules

### [Classical mechanics](../physics/classical_mechanics/classical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Ballistic coefficient and drag](../physics/classical_mechanics/ballistics/drag_deceleration/drag_deceleration.md) | `B = m / (C_d * A_b); a_d = rho * v**2 / (2 * B)` | Derived formula | Proved from its stated assumptions |
| [Ideal lift of a spinning ball](../physics/classical_mechanics/ballistics/spinning_ball_lift/spinning_ball_lift.md) | `F_m = (4/3) * 4 * pi**2 * r**3 * n * rho * v` | Law | Stated, not proved |
| [Load factor (g-force)](../physics/classical_mechanics/forces/load_factor/load_factor.md) | `n_z = F_up / W` | Definition | Stated, not proved |
| [Speed lost to drag over distance](../physics/classical_mechanics/ballistics/drag_speed_loss/drag_speed_loss.md) | `v = v_0 * exp(-rho * x / (2 * B))` | Derived formula | Proved from its stated assumptions |

### [Fluid dynamics](../physics/fluid_dynamics/fluid_dynamics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Air drag](../physics/fluid_dynamics/drag/air_drag/air_drag.md) | `F_d = C_d * rho * A_b * v**2 / 2` | Experimental formula | Stated, not proved |
| [Bernoulli's equation](../physics/fluid_dynamics/fluid_flow/bernoulli_equation/bernoulli_equation.md) | `p_1 + rho * v_1**2 / 2 + rho * g * y_1 = p_2 + rho * v_2**2 / 2 + rho * g * y_2` | Derived formula | Proved from its stated assumptions |
| [Dynamic pressure](../physics/fluid_dynamics/lift/dynamic_pressure/dynamic_pressure.md) | `q = rho * v**2 / 2` | Definition | Stated, not proved |
| [Induced drag coefficient](../physics/fluid_dynamics/drag/induced_drag/induced_drag.md) | `C_Di = C_L**2 / (pi * AR * e)` | Experimental formula | Stated, not proved |
| [Lift](../physics/fluid_dynamics/lift/lift_force/lift_force.md) | `L = C_L * rho * S * v**2 / 2` | Experimental formula | Stated, not proved |
| [Lift-to-drag ratio](../physics/fluid_dynamics/lift/lift_to_drag_ratio/lift_to_drag_ratio.md) | `r_LD = L / F_d` | Definition | Stated, not proved |
| [Mach number](../physics/fluid_dynamics/compressible_flow/mach_number/mach_number.md) | `Ma = v / c` | Definition | Stated, not proved |
| [Pressure jump across a normal shock](../physics/fluid_dynamics/explosions_and_blast_waves/normal_shock_pressure/normal_shock_pressure.md) | `p_2 / p_1 = (2 * gamma * Ma**2 - (gamma - 1)) / (gamma + 1)` | Law | Stated, not proved |
| [Propeller thrust](../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) | `T = C_T * rho * n**2 * D**4` | Experimental formula | Stated, not proved |
| [Reynolds number for a pipe](../physics/fluid_dynamics/turbulence/reynolds_number/reynolds_number.md) | `Re = rho * v * D / mu` | Definition | Stated, not proved |
| [Rotor airflow on the body](../physics/fluid_dynamics/drag/airflow_on_body/airflow_on_body.md) | `F_b = C_b * rho * A_s * v_b**2 / 2` | Experimental formula | Stated, not proved |
| [Rotor figure of merit](../physics/fluid_dynamics/rotor_momentum_theory/figure_of_merit/figure_of_merit.md) | `FM = P_i / P_s` | Definition | Stated, not proved |
| [Rotor ground effect (Cheeseman–Bennett)](../physics/fluid_dynamics/propellers/ground_effect/ground_effect.md) | `T_g = T / (1 - (R / (4 * z))**2)` | Experimental formula | Stated, not proved |
| [Stall speed in level flight](../physics/fluid_dynamics/lift/stall_speed/stall_speed.md) | `v_s = sqrt(2 * W / (rho * S * C_Lmax))` | Derived formula | Proved from its stated assumptions |
| [Steady glide](../physics/fluid_dynamics/lift/glide_ratio/glide_ratio.md) | `d / h = L / F_d` | Derived formula | Proved from its stated assumptions |
| [Terminal speed](../physics/fluid_dynamics/drag/terminal_speed/terminal_speed.md) | `v_t = sqrt(2 * W / (C_d * rho * A_b))` | Derived formula | Proved from its stated assumptions |

### [Waves and acoustics](../physics/waves_and_acoustics/waves_and_acoustics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Speed of sound in a gas](../physics/waves_and_acoustics/sound/gas_sound_speed/gas_sound_speed.md) | `c = sqrt(gamma * R * T / M)` | Derived formula | Proved from its stated assumptions |

### [Earth and environmental physics](../physics/earth_and_environmental_physics/earth_and_environmental_physics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Betz limit](../physics/earth_and_environmental_physics/renewable_energy/betz_limit/betz_limit.md) | `C_P <= 16 / 27` | Derived formula | Proved from its stated assumptions |
| [Power carried by wind](../physics/earth_and_environmental_physics/renewable_energy/wind_power/wind_power.md) | `P_w = rho * A * v**3 / 2` | Derived formula | Proved from its stated assumptions |

## Objects

- [Ball](../objects/ball/ball.md)
- [Car](../objects/car/car.md)
- [Drone with four propellers](../objects/drone/drone.md)
- [Football](../objects/football/football.md)
- [Motor with propeller](../objects/motor_with_propeller/motor_with_propeller.md)
- [Paper plane](../objects/paper_plane/paper_plane.md)
- [Propeller](../objects/propeller/propeller.md)
- [Wind turbine](../objects/wind_turbine/wind_turbine.md)
<!-- END GENERATED: links -->
