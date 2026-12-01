---
tags: [situation]
---

# Motor with propeller: Hovering away from the ground

<!-- BEGIN GENERATED: links -->
**Object:** [Motor with propeller](../motor_with_propeller.md)

**Conditions:** still air; steady height and spin; away from the ground

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| weight | down | [Weight](../../../physics/classical_mechanics/forces/weight/weight.md) | – |
| thrust | up | [Propeller thrust](../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) | [Ideal hover thrust](../../../physics/fluid_dynamics/rotor_momentum_theory/hover_thrust/hover_thrust.md) |
| airflow on the body | down | [Rotor airflow on the body](../../../physics/fluid_dynamics/drag/airflow_on_body/airflow_on_body.md) | – |
| air resistance to the propeller's spin | opposite to the propeller's spin | [Propeller torque](../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | – |
| guide torque on the motor body | same direction as the propeller's spin | [Newton's second law for rotation](../../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md) | – |

**Other rules:** [Newton's second law](../../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../../physics/classical_mechanics/forces/load_factor/load_factor.md), [DC motor torque](../../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md), [Propeller disk area](../../../physics/fluid_dynamics/propellers/propeller_disk_area/propeller_disk_area.md), [Mass flow rate](../../../physics/fluid_dynamics/fluid_flow/mass_flow_rate/mass_flow_rate.md), [Far wake speed in hover](../../../physics/fluid_dynamics/rotor_momentum_theory/far_wake_speed/far_wake_speed.md), [Ideal hover air speed](../../../physics/fluid_dynamics/rotor_momentum_theory/hover_air_speed/hover_air_speed.md), [Ideal rotor power](../../../physics/fluid_dynamics/rotor_momentum_theory/rotor_disk_power/rotor_disk_power.md), [Ideal hover power](../../../physics/fluid_dynamics/rotor_momentum_theory/ideal_hover_power/ideal_hover_power.md)

**Results:** [Motor with propeller: hover condition](../results/motor_with_propeller_hover_condition/motor_with_propeller_hover_condition.md), [Motor with propeller: maximum extra mass](../results/motor_with_propeller_maximum_extra_mass/motor_with_propeller_maximum_extra_mass.md), [Motor with propeller: ideal hover power](../results/motor_with_propeller_hover_power/motor_with_propeller_hover_power.md), [Motor with propeller: guide torque](../results/motor_with_propeller_guide_torque/motor_with_propeller_guide_torque.md), [Motor with propeller: full-power thrust](../results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)

**Missing rules:** torque from air on the motor body
<!-- END GENERATED: links -->

In a steady hover, the upward and downward forces balance, and the load factor is 1.

The propeller's airflow can push the body down. **Leave this force out if the measured thrust already includes it.** If it's separate, thrust must balance both the weight and this force. The combined results on this page ignore it, so use them only if it's very small or already included in the thrust. If it's included, don't use that reduced thrust in the ideal hover formulas. They need the propeller's own thrust.

As a rough guide, the rotor should be more than 1.5 propeller diameters above the ground. Below that, ground effect can matter.

Air can also twist the motor body. **Use the guide torque result only if this torque, about the propeller's axis, is small enough to ignore.** Phybook doesn't have a rule for it yet.
