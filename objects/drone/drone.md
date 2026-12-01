---
tags: [object]
---

# Drone with four propellers

<!-- BEGIN GENERATED: facts -->
**Directions and signs:** Up is positive. Anticlockwise torque, seen from above, is positive.

| Property | Meaning | Unit |
|---|---|---|
| `W` | total weight, including the battery and load | `N` |
| `A` | disk area of one propeller | `m^2` |
<!-- END GENERATED: facts -->

A simple drone with four matching motors and propellers, its centre of mass in the middle and its propellers level. **It reuses the motor-with-propeller entry**, but without the guide that stops its body spinning.

Two propellers spin clockwise and two spin anticlockwise, so the torques on the drone's body can balance.

This page covers only an ideal hover. It doesn't cover the flight controller, how the drone tilts or moves, or how its propellers affect each other. **It can't tell you whether a real drone is safe to fly.**

<!-- BEGIN GENERATED: links -->
## Connections

- **Parts:** [Motor with propeller](../motor_with_propeller/motor_with_propeller.md)
- **Fields:** [Propulsion Physics](../../fields/field_propulsion_physics.md), [Dynamics](../../fields/field_dynamics.md), [Aerodynamics](../../fields/field_aerodynamics.md), [Rotational Dynamics](../../fields/field_rotational_dynamics.md)

### Situations

- [Hovering away from the ground](situations/drone_hovering.md): [Weight](../../physics/classical_mechanics/forces/weight/weight.md), [Propeller thrust](../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md), [Ideal hover thrust](../../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md), [Rotor airflow on the body](../../physics/fluid_dynamics/drag/airflow_on_body/airflow_on_body.md), [Propeller torque](../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Balanced forces](../../physics/classical_mechanics/statics/force_equilibrium/force_equilibrium.md), [Balanced torques](../../physics/classical_mechanics/statics/torque_equilibrium/torque_equilibrium.md), [Newton's second law](../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Load factor (g-force)](../../physics/classical_mechanics/forces/load_factor/load_factor.md), [Rotor figure of merit](../../physics/fluid_dynamics/rotor_momentum_theory/figure_of_merit/figure_of_merit.md), [Ideal hover air speed](../../physics/fluid_dynamics/rotor_momentum_theory/hover_air_speed/hover_air_speed.md), [Ideal hover power](../../physics/fluid_dynamics/rotor_momentum_theory/ideal_hover_power/ideal_hover_power.md), [DC motor torque](../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Battery voltage under load](../../physics/electromagnetism/batteries/battery_terminal_voltage/battery_terminal_voltage.md)

### Physics by sector

- **[Classical mechanics](../../physics/classical_mechanics/classical_mechanics.md):** [Weight](../../physics/classical_mechanics/forces/weight/weight.md), [Balanced forces](../../physics/classical_mechanics/statics/force_equilibrium/force_equilibrium.md), [Balanced torques](../../physics/classical_mechanics/statics/torque_equilibrium/torque_equilibrium.md), [Newton's second law](../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Load factor (g-force)](../../physics/classical_mechanics/forces/load_factor/load_factor.md)
- **[Fluid dynamics](../../physics/fluid_dynamics/fluid_dynamics.md):** [Propeller thrust](../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md), [Ideal hover thrust](../../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md), [Rotor airflow on the body](../../physics/fluid_dynamics/drag/airflow_on_body/airflow_on_body.md), [Propeller torque](../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Rotor figure of merit](../../physics/fluid_dynamics/rotor_momentum_theory/figure_of_merit/figure_of_merit.md), [Ideal hover air speed](../../physics/fluid_dynamics/rotor_momentum_theory/hover_air_speed/hover_air_speed.md), [Ideal hover power](../../physics/fluid_dynamics/rotor_momentum_theory/ideal_hover_power/ideal_hover_power.md)
- **[Electromagnetism](../../physics/electromagnetism/electromagnetism.md):** [DC motor torque](../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Battery voltage under load](../../physics/electromagnetism/batteries/battery_terminal_voltage/battery_terminal_voltage.md)

### Results

- [Drone: thrust from each propeller](results/drone_rotor_thrust/drone_rotor_thrust.md) (Proved from its stated assumptions)
- [Drone: ideal hover power](results/drone_hover_power/drone_hover_power.md) (Proved from its stated assumptions)

### Missing rules

- flight controller and sensors
- tilting and moving sideways
- how propellers affect each other
- turning left or right
- battery flight time
- flight controller and stability
<!-- END GENERATED: links -->
