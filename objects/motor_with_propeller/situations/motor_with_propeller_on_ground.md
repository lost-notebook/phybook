---
tags: [situation]
---

# Motor with propeller: On the ground

<!-- BEGIN GENERATED: links -->
**Object:** [Motor with propeller](../motor_with_propeller.md)

**Conditions:** at rest on level ground; propeller still or spinning steadily; thrust no greater than weight; no wind; the ground puts no torque on the motor body about the propeller's axis

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| weight | down | [Weight](../../../physics/classical_mechanics/forces/weight/weight.md) | – |
| thrust | up | [Propeller thrust](../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) | – |
| ground support | up | [Ground support](../../../physics/classical_mechanics/forces/ground_support/ground_support.md) | – |
| air resistance to the propeller's spin | opposite to the propeller's spin | [Propeller torque](../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | – |
| guide torque on the motor body | same direction as the propeller's spin | [Newton's second law for rotation](../../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md) | – |

**Other rules:** [Newton's second law](../../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../../physics/classical_mechanics/forces/load_factor/load_factor.md), [DC motor torque](../../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md)

**Results:** [Motor with propeller: guide torque](../results/motor_with_propeller_guide_torque/motor_with_propeller_guide_torque.md)

**Missing rules:** airflow on the body near the ground; torque from air on the motor body
<!-- END GENERATED: links -->

The ground supports whatever part of the weight the thrust doesn't. If thrust becomes greater than weight, the unit starts to rise, and this situation no longer applies.

Use thrust and torque data measured this close to the ground. The ideal hover formulas don't apply here. The ground-effect rule might not either, because the propeller may be too low. Air can also push on the body, but Phybook doesn't have a rule for that near the ground yet. If it matters, the ground support formula alone isn't enough.

If the propeller isn't spinning, thrust and both torques are zero.

Air can also twist the motor body. **Use the guide torque result only if this torque, about the propeller's axis, is small enough to ignore.** Phybook doesn't have a rule for it yet.
