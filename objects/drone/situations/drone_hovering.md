---
tags: [situation]
---

# Drone with four propellers: Hovering away from the ground

<!-- BEGIN GENERATED: links -->
**Object:** [Drone with four propellers](../drone.md)

**Conditions:** level in still air; steady height and spin speeds; four matching rotors; away from the ground and other surfaces; propellers don't affect each other

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| weight | down | [Weight](../../../physics/classical_mechanics/forces/weight/weight.md) | – |
| thrust from propeller 1 | up | [Propeller thrust](../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) | [Ideal hover thrust](../../../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md) |
| thrust from propeller 2 | up | [Propeller thrust](../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) | [Ideal hover thrust](../../../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md) |
| thrust from propeller 3 | up | [Propeller thrust](../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) | [Ideal hover thrust](../../../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md) |
| thrust from propeller 4 | up | [Propeller thrust](../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) | [Ideal hover thrust](../../../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md) |
| airflow on the body | down | [Rotor airflow on the body](../../../physics/fluid_dynamics/drag/airflow_on_body/airflow_on_body.md) | – |
| torque on the body from motor and propeller 1 | anticlockwise | [Propeller torque](../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | – |
| torque on the body from motor and propeller 2 | clockwise | [Propeller torque](../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | – |
| torque on the body from motor and propeller 3 | anticlockwise | [Propeller torque](../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | – |
| torque on the body from motor and propeller 4 | clockwise | [Propeller torque](../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | – |

**Other rules:** [Balanced forces](../../../physics/classical_mechanics/statics/force_equilibrium/force_equilibrium.md), [Balanced torques](../../../physics/classical_mechanics/statics/torque_equilibrium/torque_equilibrium.md), [Newton's second law](../../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Load factor (g-force)](../../../physics/classical_mechanics/forces/load_factor/load_factor.md), [Rotor figure of merit](../../../physics/fluid_dynamics/rotor_momentum_theory/figure_of_merit/figure_of_merit.md), [Ideal hover air speed](../../../physics/fluid_dynamics/rotor_momentum_theory/hover_air_speed/hover_air_speed.md), [Ideal hover power](../../../physics/fluid_dynamics/rotor_momentum_theory/ideal_hover_power/ideal_hover_power.md), [DC motor torque](../../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Battery voltage under load](../../../physics/electromagnetism/batteries/battery_terminal_voltage/battery_terminal_voltage.md)

**Results:** [Drone: thrust from each propeller](../results/drone_rotor_thrust/drone_rotor_thrust.md), [Drone: ideal hover power](../results/drone_hover_power/drone_hover_power.md)

**Missing rules:** how propellers affect each other; flight controller and stability
<!-- END GENERATED: links -->

Each propeller has its **own** thrust, so count all four. At a steady spin, each motor and propeller turns the body the opposite way to its spin. With matching pairs, these torques cancel.

**The single unit's guide isn't here, so its guide-torque result doesn't apply.** Real drones are constantly adjusted by a flight controller. Enough total thrust to hover doesn't mean the drone is stable.

If the thrust measurements don't already include air pushing down on the body, the propellers must make extra thrust. The results on this page ignore that force. If the measured thrust includes it, don't use that reduced thrust to work out power. The propellers' own thrust is higher, so they need more power than these results show. As a rough guide, stay at least three rotor radii above the ground. Several nearby rotors can change this.
