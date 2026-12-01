---
tags: [field]
---

# Vehicle Dynamics

<!-- BEGIN GENERATED: links -->
**Priority:** high · **Order:** 13 of 30

## Rules

### [Classical mechanics](../physics/classical_mechanics/classical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Angle where an object tips](../physics/classical_mechanics/statics/tipping_angle/tipping_angle.md) | `tan(theta) = b / h` | Derived formula | Proved from its stated assumptions |
| [Banked turn without friction](../physics/classical_mechanics/vehicle_dynamics/banked_turn/banked_turn.md) | `tan(theta) = v**2 / (g * r)` | Derived formula | Proved from its stated assumptions |
| [Braking distance](../physics/classical_mechanics/vehicle_dynamics/braking_distance/braking_distance.md) | `d = v**2 / (2 * mu * g)` | Derived formula | Proved from its stated assumptions |
| [Centripetal force](../physics/classical_mechanics/dynamics/centripetal_force/centripetal_force.md) | `F_c = m * v**2 / r` | Derived formula | Proved from its stated assumptions |
| [Driving force from engine torque](../physics/classical_mechanics/vehicle_dynamics/wheel_drive_force/wheel_drive_force.md) | `F = eta * G * tau_e / R` | Derived formula | Proved from its stated assumptions |
| [Flat-road cornering limit](../physics/classical_mechanics/vehicle_dynamics/cornering_limit/cornering_limit.md) | `v_max = sqrt(mu_s * g * r)` | Derived formula | Proved from its stated assumptions |
| [Force needed at a steady speed](../physics/classical_mechanics/vehicle_dynamics/road_load/road_load.md) | `F = F_d + F_rr + W_par` | Derived formula | Proved from its stated assumptions |
| [Power from a moving force](../physics/classical_mechanics/energy/mechanical_power/mechanical_power.md) | `P = F * v` | Definition | Stated, not proved |
| [Rolling resistance](../physics/classical_mechanics/friction/rolling_resistance/rolling_resistance.md) | `F_rr = C_rr * N` | Experimental formula | Stated, not proved |
| [Rolling without slipping](../physics/classical_mechanics/rotational_motion/rolling_without_slipping/rolling_without_slipping.md) | `v = R * omega` | Definition | Stated, not proved |
| [Rollover limit on a flat turn](../physics/classical_mechanics/vehicle_dynamics/rollover_limit/rollover_limit.md) | `a_y = g * t / (2 * h)` | Derived formula | Proved from its stated assumptions |
| [Rotational power](../physics/classical_mechanics/rotational_motion/rotational_power/rotational_power.md) | `P = tau * omega` | Definition | Stated, not proved |
| [Tyre slip while braking](../physics/classical_mechanics/vehicle_dynamics/tyre_slip/tyre_slip.md) | `s = (v - R_e * omega) / v` | Definition | Stated, not proved |
| [Weight transfer while braking](../physics/classical_mechanics/vehicle_dynamics/weight_transfer/weight_transfer.md) | `dN = m * a_b * h / L` | Derived formula | Proved from its stated assumptions |

### [Fluid dynamics](../physics/fluid_dynamics/fluid_dynamics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Air drag](../physics/fluid_dynamics/drag/air_drag/air_drag.md) | `F_d = C_d * rho * A_b * v**2 / 2` | Experimental formula | Stated, not proved |

### [Thermodynamics and heat transfer](../physics/thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Heat engine efficiency](../physics/thermodynamics_and_heat_transfer/heat_engines/engine_efficiency/engine_efficiency.md) | `e = W / Q_h` | Definition | Stated, not proved |

## Objects

- [Bicycle wheel](../objects/bicycle_wheel/bicycle_wheel.md)
- [Car](../objects/car/car.md)
- [Brake pad and disc](../objects/disc_brake/disc_brake.md)
<!-- END GENERATED: links -->
