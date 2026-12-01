---
tags: [rule, experimental]
---

# Motor shaft torque

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
tau_s = tau - tau_f
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau_s` | torque available at the shaft | `N*m` |
| `tau` | torque made inside the motor | `N*m` |
| `tau_f` | measured friction torque | `N*m` |

- **Conditions:** `tau_f >= 0`
- **Assumes:** the motor is spinning in the direction of its torque; spin speed is steady, or the torque needed to speed up the rotor is handled separately; tau_f was measured in similar conditions
- **Doesn't apply to:** a motor that isn't spinning
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Friction uses up some of the torque made inside the motor, and the rest reaches the shaft. The motor's no-load current is often used to estimate friction: `τ_f ≈ K_t i₀`.

## Worked example

A motor makes 0.20 N·m of torque, and its friction torque is 0.010 N·m (made-up values). The shaft supplies 0.19 N·m.

## When it works

Friction can change with speed, temperature and wear. If the motor is speeding up, some torque also goes into its rotor.

## Common mistakes

- Subtracting friction twice.
- Using friction measured at a very different speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electric motors](../electric_motors.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md), [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Used in results:** [Motor with propeller: full-power thrust](../../../../objects/motor_with_propeller/results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)
- **Related:** [DC motor torque](../dc_motor_torque/dc_motor_torque.md)
- **Situations:** [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md)
- **Objects:** [Motor](../../../../objects/motor/motor.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://web.mit.edu/drela/Public/web/qprop/motor1_theory.pdf>: A simple motor model that uses the no-load current to represent friction
- <https://ntrs.nasa.gov/api/citations/19900017265/downloads/19900017265.pdf>: Motor torque split between speeding up, friction and the load, including friction that changes with speed (equations 7–8, page 88, PDF page 96)
<!-- END GENERATED: links -->
