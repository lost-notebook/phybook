---
tags: [rule, experimental]
---

# Propeller torque

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
Q = C_Q * rho * n**2 * D**5
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | size of the air's resisting torque | `N*m` |
| `C_Q` | measured torque coefficient | none |
| `rho` | air density | `kg/m^3` |
| `n` | spin speed, in turns per second | `rev/s` |
| `D` | propeller diameter | `m` |

- **Conditions:** `rho > 0`; `n >= 0`; `D > 0`
- **Assumes:** C_Q was measured for this propeller in matching conditions
- **Doesn't apply to:** conditions where C_Q wasn't measured
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Air resists a spinning propeller with a torque. At a steady spin, the shaft must supply the same amount of torque to keep the propeller turning. The motor also has to overcome its own friction.

## Worked example

A 0.30 m propeller spins at 100 turns per second in air with a density of 1.2 kg/m³, and `C_Q = 0.0080` (made-up values). The torque is `0.0080 × 1.2 × 100² × 0.30⁵ ≈ 0.23 N·m`.

## When it works

Use a `C_Q` measured for the same propeller in similar conditions. The formula gives the torque's size. Its direction is opposite to the propeller's spin.

## Common mistakes

- Using RPM or rad/s for `n`. This formula needs **turns per second**.
- Using a power coefficient as `C_Q`. With these definitions, the power coefficient is `2π × C_Q`.
- Assuming motor torque always equals `Q`. They can differ because of motor friction or changes in spin speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Propellers](../propellers.md)
- **Also in:** [Classical mechanics](../../../classical_mechanics/classical_mechanics.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md), [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Used to derive:** [Propeller efficiency](../propeller_efficiency/propeller_efficiency.md)
- **Used in results:** [Motor with propeller: full-power thrust](../../../../objects/motor_with_propeller/results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)
- **Related:** [Propeller thrust](../propeller_thrust/propeller_thrust.md), [Newton's second law for rotation](../../../classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md), [Rotational power](../../../classical_mechanics/rotational_motion/rotational_power/rotational_power.md), [DC motor torque](../../../electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Propeller advance ratio](../advance_ratio/advance_ratio.md), [Motor with propeller: guide torque](../../../../objects/motor_with_propeller/results/motor_with_propeller_guide_torque/motor_with_propeller_guide_torque.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Propeller](../../../../objects/propeller/propeller.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Section 11.7.4: propeller torque from a torque coefficient, air density, spin speed and diameter
<!-- END GENERATED: links -->
