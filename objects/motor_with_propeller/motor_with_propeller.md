---
tags: [object]
---

# Motor with propeller

<!-- BEGIN GENERATED: facts -->
**Directions and signs:** Up is positive for movement. Weight, thrust and drag are given as sizes, along with the direction each one acts. For spinning, the propeller's direction is positive.

| Property | Meaning | Unit |
|---|---|---|
| `m` | mass of everything being lifted | `kg` |
| `m_unit` | mass of the unit without extra load | `kg` |
| `T_max` | maximum thrust in the actual conditions | `N` |
| `D` | propeller diameter | `m` |
| `A_b` | body area used to measure air drag | `m^2` |
| `A_s` | body area in the propeller's airflow | `m^2` |
<!-- END GENERATED: facts -->

The propeller spins horizontally, with its shaft pointing up. A frictionless guide lets the whole unit move **only up and down**, and stops the motor's body from spinning. There is no wind.

Here, `m` is the mass of everything being lifted, including any extra load.

- **Thrust and the air pushed down are the same effect.** Count it only once.
- **Gravity always acts**, on the ground and in the air. G-force is different: it's how heavy the unit feels.
- **Ideal hover power isn't battery power.** The battery must supply more.
- To find the maximum extra mass, use a measured maximum thrust or the **full-power thrust** result. That result works out thrust from the battery, motor and propeller. It's for a simple DC motor connected directly to a battery, and it **doesn't check whether the parts are within safe limits**.

<!-- BEGIN GENERATED: links -->
## Connections

- **Parts:** [Motor](../motor/motor.md), [Propeller](../propeller/propeller.md)
- **Part of:** [Drone with four propellers](../drone/drone.md)
- **Fields:** [Dynamics](../../fields/field_dynamics.md), [Aerodynamics](../../fields/field_aerodynamics.md), [Propulsion Physics](../../fields/field_propulsion_physics.md), [Rotational Dynamics](../../fields/field_rotational_dynamics.md), [Electromagnetism](../../fields/field_electromagnetism.md)

### Situations

- [On the ground](situations/motor_with_propeller_on_ground.md): [Weight](../../physics/classical_mechanics/forces/weight/weight.md), [Propeller thrust](../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md), [Ground support](../../physics/classical_mechanics/forces/ground_support/ground_support.md), [Propeller torque](../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Newton's second law for rotation](../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md), [Newton's second law](../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../physics/classical_mechanics/forces/load_factor/load_factor.md), [DC motor torque](../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md)
- [Hovering away from the ground](situations/motor_with_propeller_hovering.md): [Weight](../../physics/classical_mechanics/forces/weight/weight.md), [Propeller thrust](../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md), [Ideal hover thrust](../../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md), [Rotor airflow on the body](../../physics/fluid_dynamics/drag/airflow_on_body/airflow_on_body.md), [Propeller torque](../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Newton's second law for rotation](../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md), [Newton's second law](../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../physics/classical_mechanics/forces/load_factor/load_factor.md), [DC motor torque](../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md), [Propeller disk area](../../physics/fluid_dynamics/propellers/propeller_disk_area/propeller_disk_area.md), [Mass flow rate](../../physics/fluid_dynamics/fluid_flow/mass_flow_rate/mass_flow_rate.md), [Far wake speed in hover](../../physics/fluid_dynamics/rotor_momentum_theory/far_wake_speed/far_wake_speed.md), [Ideal hover air speed](../../physics/fluid_dynamics/rotor_momentum_theory/hover_air_speed/hover_air_speed.md), [Ideal rotor power](../../physics/fluid_dynamics/rotor_momentum_theory/rotor_disk_power/rotor_disk_power.md), [Ideal hover power](../../physics/fluid_dynamics/rotor_momentum_theory/ideal_hover_power/ideal_hover_power.md)
- [Hovering near the ground](situations/motor_with_propeller_hovering_near_ground.md): [Weight](../../physics/classical_mechanics/forces/weight/weight.md), [Rotor ground effect (Cheeseman–Bennett)](../../physics/fluid_dynamics/propellers/ground_effect/ground_effect.md), [Propeller thrust](../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md), [Propeller torque](../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Newton's second law for rotation](../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md), [Newton's second law](../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../physics/classical_mechanics/forces/load_factor/load_factor.md), [DC motor torque](../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md)
- [Climbing](situations/motor_with_propeller_climbing.md): [Weight](../../physics/classical_mechanics/forces/weight/weight.md), [Propeller thrust](../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md), [Air drag](../../physics/fluid_dynamics/drag/air_drag/air_drag.md), [Propeller torque](../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Newton's second law for rotation](../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md), [Newton's second law](../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../physics/classical_mechanics/forces/load_factor/load_factor.md), [DC motor torque](../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md)
- [Descending](situations/motor_with_propeller_descending.md): [Weight](../../physics/classical_mechanics/forces/weight/weight.md), [Propeller thrust](../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md), [Air drag](../../physics/fluid_dynamics/drag/air_drag/air_drag.md), [Propeller torque](../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Newton's second law for rotation](../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md), [Newton's second law](../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../physics/classical_mechanics/forces/load_factor/load_factor.md), [DC motor torque](../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md)

### Physics by sector

- **[Classical mechanics](../../physics/classical_mechanics/classical_mechanics.md):** [Weight](../../physics/classical_mechanics/forces/weight/weight.md), [Ground support](../../physics/classical_mechanics/forces/ground_support/ground_support.md), [Newton's second law for rotation](../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md), [Newton's second law](../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../physics/classical_mechanics/forces/load_factor/load_factor.md), [Angular speed from turns per second](../../physics/classical_mechanics/rotational_motion/spin_rate/spin_rate.md)
- **[Fluid dynamics](../../physics/fluid_dynamics/fluid_dynamics.md):** [Propeller thrust](../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md), [Propeller torque](../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Ideal hover thrust](../../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md), [Rotor airflow on the body](../../physics/fluid_dynamics/drag/airflow_on_body/airflow_on_body.md), [Propeller disk area](../../physics/fluid_dynamics/propellers/propeller_disk_area/propeller_disk_area.md), [Mass flow rate](../../physics/fluid_dynamics/fluid_flow/mass_flow_rate/mass_flow_rate.md), [Far wake speed in hover](../../physics/fluid_dynamics/rotor_momentum_theory/far_wake_speed/far_wake_speed.md), [Ideal hover air speed](../../physics/fluid_dynamics/rotor_momentum_theory/hover_air_speed/hover_air_speed.md), [Ideal rotor power](../../physics/fluid_dynamics/rotor_momentum_theory/rotor_disk_power/rotor_disk_power.md), [Ideal hover power](../../physics/fluid_dynamics/rotor_momentum_theory/ideal_hover_power/ideal_hover_power.md), [Rotor ground effect (Cheeseman–Bennett)](../../physics/fluid_dynamics/propellers/ground_effect/ground_effect.md), [Air drag](../../physics/fluid_dynamics/drag/air_drag/air_drag.md)
- **[Electromagnetism](../../physics/electromagnetism/electromagnetism.md):** [DC motor torque](../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md), [Battery voltage under load](../../physics/electromagnetism/batteries/battery_terminal_voltage/battery_terminal_voltage.md), [DC motor voltage at steady current](../../physics/electromagnetism/electric_motors/motor_voltage_balance/motor_voltage_balance.md), [Motor back-EMF](../../physics/electromagnetism/electric_motors/motor_back_emf/motor_back_emf.md), [Motor shaft torque](../../physics/electromagnetism/electric_motors/motor_shaft_torque/motor_shaft_torque.md)

### Results

- [Motor with propeller: hover condition](results/motor_with_propeller_hover_condition/motor_with_propeller_hover_condition.md) (Proved from its stated assumptions)
- [Motor with propeller: climb acceleration](results/motor_with_propeller_climb_acceleration/motor_with_propeller_climb_acceleration.md) (Proved from its stated assumptions)
- [Motor with propeller: descent acceleration](results/motor_with_propeller_descent_acceleration/motor_with_propeller_descent_acceleration.md) (Proved from its stated assumptions)
- [Motor with propeller: maximum extra mass](results/motor_with_propeller_maximum_extra_mass/motor_with_propeller_maximum_extra_mass.md) (Proved from its stated assumptions)
- [Motor with propeller: ideal hover power](results/motor_with_propeller_hover_power/motor_with_propeller_hover_power.md) (Proved from its stated assumptions)
- [Motor with propeller: guide torque](results/motor_with_propeller_guide_torque/motor_with_propeller_guide_torque.md) (Proved from its stated assumptions)
- [Motor with propeller: full-power thrust](results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md) (Proved from its stated assumptions)

### Missing rules

- speed controller
- airflow on the body near the ground
- torque from air on the motor body
- airflow on the body while climbing
- airflow on the body while descending
- propeller in vortex ring state
<!-- END GENERATED: links -->
