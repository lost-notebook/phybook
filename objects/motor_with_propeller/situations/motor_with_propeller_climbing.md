---
tags: [situation]
---

# Motor with propeller: Climbing

<!-- BEGIN GENERATED: links -->
**Object:** [Motor with propeller](../motor_with_propeller.md)

**Conditions:** moving up; steady spin; still air; away from the ground

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| weight | down | [Weight](../../../physics/classical_mechanics/forces/weight/weight.md) | – |
| thrust | up | [Propeller thrust](../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) | – |
| air drag on the body | down | [Air drag](../../../physics/fluid_dynamics/drag/air_drag/air_drag.md) | – |
| airflow on the body from the propeller | down | **missing** | – |
| air resistance to the propeller's spin | opposite to the propeller's spin | [Propeller torque](../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | – |
| guide torque on the motor body | same direction as the propeller's spin | [Newton's second law for rotation](../../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md) | – |

**Other rules:** [Newton's second law](../../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../../physics/classical_mechanics/forces/load_factor/load_factor.md), [DC motor torque](../../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md)

**Results:** [Motor with propeller: climb acceleration](../results/motor_with_propeller_climb_acceleration/motor_with_propeller_climb_acceleration.md), [Motor with propeller: guide torque](../results/motor_with_propeller_guide_torque/motor_with_propeller_guide_torque.md)

**Missing rules:** airflow on the body while climbing; torque from air on the motor body
<!-- END GENERATED: links -->

Air drag acts **down** because the unit is moving up. It speeds up only if thrust is greater than all the downward forces together. A steady climb has no acceleration, so its load factor is 1.

Use thrust and torque coefficients measured at this climb speed, as hover values may be wrong. Don't use the ideal hover formulas.

The propeller also pushes air over the body, and Phybook doesn't have a rule for this during a climb yet. If you use test data for the combined airflow on the body, it replaces the separate air drag. Don't count both.

Air can also twist the motor body. **Use the guide torque result only if this torque, about the propeller's axis, is small enough to ignore.** Phybook doesn't have a rule for it yet.
