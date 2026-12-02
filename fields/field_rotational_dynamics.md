---
tags: [field]
---

# Rotational Dynamics

<!-- BEGIN GENERATED: links -->
**Priority:** essential · **Order:** 4 of 42

## Rules

### [Classical mechanics](../physics/classical_mechanics/classical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Angular acceleration](../physics/classical_mechanics/rotational_motion/angular_acceleration/angular_acceleration.md) | `alpha(t) = d(omega)/dt` | Definition | Stated, not proved |
| [Angular momentum](../physics/classical_mechanics/rotational_motion/angular_momentum/angular_momentum.md) | `L = I * omega` | Definition | Stated, not proved |
| [Angular speed from turns per second](../physics/classical_mechanics/rotational_motion/spin_rate/spin_rate.md) | `omega = 2 * pi * n` | Definition | Stated, not proved |
| [Angular velocity](../physics/classical_mechanics/rotational_motion/angular_velocity/angular_velocity.md) | `omega(t) = d(theta)/dt` | Definition | Stated, not proved |
| [Centripetal acceleration](../physics/classical_mechanics/motion/centripetal_acceleration/centripetal_acceleration.md) | `a_c = v**2 / r` | Derived formula | Proved from its stated assumptions |
| [Centripetal force](../physics/classical_mechanics/dynamics/centripetal_force/centripetal_force.md) | `F_c = m * v**2 / r` | Derived formula | Proved from its stated assumptions |
| [Conservation of angular momentum](../physics/classical_mechanics/rotational_motion/angular_momentum_conservation/angular_momentum_conservation.md) | `L_i = L_f` | Law | Stated, not proved |
| [Moment of inertia](../physics/classical_mechanics/rotational_motion/moment_of_inertia/moment_of_inertia.md) | `I = sum of m_j * r_j**2 over all particles j` | Definition | Stated, not proved |
| [Moment of inertia of a solid disk](../physics/classical_mechanics/rotational_motion/disk_moment_of_inertia/disk_moment_of_inertia.md) | `I = M * R**2 / 2` | Derived formula | Proved from its stated assumptions |
| [Newton's second law for rotation](../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md) | `tau_net = I * alpha` | Law | Stated, not proved |
| [Parallel-axis theorem](../physics/classical_mechanics/rotational_motion/parallel_axis_theorem/parallel_axis_theorem.md) | `I = I_cm + M * d**2` | Derived formula | Proved from its stated assumptions |
| [Rolling without slipping](../physics/classical_mechanics/rotational_motion/rolling_without_slipping/rolling_without_slipping.md) | `v = R * omega` | Definition | Stated, not proved |
| [Rotational kinetic energy](../physics/classical_mechanics/rotational_motion/rotational_kinetic_energy/rotational_kinetic_energy.md) | `K = I * omega**2 / 2` | Derived formula | Proved from its stated assumptions |
| [Rotational power](../physics/classical_mechanics/rotational_motion/rotational_power/rotational_power.md) | `P = tau * omega` | Definition | Stated, not proved |
| [Speed of a point on a spinning object](../physics/classical_mechanics/rotational_motion/tangential_speed/tangential_speed.md) | `v = r * omega` | Derived formula | Proved from its stated assumptions |
| [Spin with constant angular acceleration](../physics/classical_mechanics/rotational_motion/constant_angular_acceleration/constant_angular_acceleration.md) | `omega = omega_0 + alpha * t; theta = theta_0 + omega_0 * t + alpha * t**2 / 2` | Derived formula | Proved from its stated assumptions |
| [Torque](../physics/classical_mechanics/rotational_motion/torque/torque.md) | `tau = r * F * sin(theta)` | Definition | Stated, not proved |

### [Materials and solid mechanics](../physics/materials_and_solid_mechanics/materials_and_solid_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Bearing friction (Petrov)](../physics/materials_and_solid_mechanics/wear_and_lubrication/petrov_bearing_torque/petrov_bearing_torque.md) | `tau_b = 2 * pi * mu * r**3 * b * omega / c` | Derived formula | Proved from its stated assumptions |
| [Twisting a round shaft](../physics/materials_and_solid_mechanics/torsion/shaft_torsion/shaft_torsion.md) | `J = pi * R**4 / 2; phi = T * L / (G * J); tau_max = T * R / J` | Derived formula | Proved from its stated assumptions |

### [Fluid dynamics](../physics/fluid_dynamics/fluid_dynamics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Propeller torque](../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | `Q = C_Q * rho * n**2 * D**5` | Experimental formula | Stated, not proved |

### [Electromagnetism](../physics/electromagnetism/electromagnetism.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Motor back-EMF](../physics/electromagnetism/electric_motors/motor_back_emf/motor_back_emf.md) | `E_b = K_t * omega` | Derived formula | Proved from its stated assumptions |
| [Motor shaft torque](../physics/electromagnetism/electric_motors/motor_shaft_torque/motor_shaft_torque.md) | `tau_s = tau - tau_f` | Experimental formula | Stated, not proved |
| [Torque on a current loop in a magnetic field](../physics/electromagnetism/magnetism/dipole_torque/dipole_torque.md) | `tau = m_d * B * sin(theta)` | Derived formula | Proved from its stated assumptions |

## Objects

- [Bicycle wheel](../objects/bicycle_wheel/bicycle_wheel.md)
- [Drone with four propellers](../objects/drone/drone.md)
- [Motor](../objects/motor/motor.md)
- [Motor with propeller](../objects/motor_with_propeller/motor_with_propeller.md)
- [Propeller](../objects/propeller/propeller.md)
- [Wind turbine](../objects/wind_turbine/wind_turbine.md)
<!-- END GENERATED: links -->
