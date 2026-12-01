---
tags: [situation]
---

# Motor with propeller: Hovering near the ground

<!-- BEGIN GENERATED: links -->
**Object:** [Motor with propeller](../motor_with_propeller.md)

**Conditions:** still air; steady height and spin; flat ground; rotor height from 0.6 to 3 times its radius

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| weight | down | [Weight](../../../physics/classical_mechanics/forces/weight/weight.md) | – |
| thrust | up | [Rotor ground effect (Cheeseman–Bennett)](../../../physics/fluid_dynamics/propellers/ground_effect/ground_effect.md) | [Propeller thrust](../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md) |
| airflow on the body | down or up | **missing** | – |
| air resistance to the propeller's spin | opposite to the propeller's spin | [Propeller torque](../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md) | – |
| guide torque on the motor body | same direction as the propeller's spin | [Newton's second law for rotation](../../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md) | – |

**Other rules:** [Newton's second law](../../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Newton's third law](../../../physics/classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [Load factor (g-force)](../../../physics/classical_mechanics/forces/load_factor/load_factor.md), [DC motor torque](../../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Resistive heating](../../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md)

**Results:** [Motor with propeller: hover condition](../results/motor_with_propeller_hover_condition/motor_with_propeller_hover_condition.md), [Motor with propeller: guide torque](../results/motor_with_propeller_guide_torque/motor_with_propeller_guide_torque.md)

**Missing rules:** airflow on the body near the ground; torque from air on the motor body
<!-- END GENERATED: links -->

The ground slows the air moving through the propeller, so the same power can make more thrust. The ground-effect rule gives the **total** thrust near the ground, not an extra force.

You can find the thrust in one of two ways, but never use both together:
1. Use the ground-effect rule with the thrust made away from the ground **at the same power**.
2. Use the propeller thrust rule with data measured at this height. It already includes ground effect.

Don't use the ideal hover formulas. They're for hovering away from the ground. Use a torque coefficient measured at this height too. The airflow also pushes on the body differently here, and Phybook doesn't have a rule for that yet.

Air can also twist the motor body. **Use the guide torque result only if this torque, about the propeller's axis, is small enough to ignore.** Phybook doesn't have a rule for it yet.
