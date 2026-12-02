---
tags: [rule, experimental]
---

# DC motor torque

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
tau = K_t * i
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau` | torque produced inside the motor, before friction | `N*m` |
| `K_t` | measured torque constant | `N*m/A` |
| `i` | current through the motor windings | `A` |

- **Conditions:** `K_t > 0`
- **Assumes:** simple DC motor with a steady magnetic field; K_t stays constant over this range of current
- **Doesn't apply to:** magnetic saturation; motors without a constant K_t
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a simple DC motor, more current produces more torque. The torque constant, `K_t`, tells you how much torque each ampere produces. This is the torque **inside** the motor. Friction makes the torque at the shaft smaller.

## Worked example

A motor has `K_t = 0.020 N·m/A`, and 10 A flows through its windings (made-up values). It produces `0.020 × 10 = 0.20 N·m` of torque, before friction.

## When it works

Use it for a simple DC motor within its normal current range. At high currents, its magnetic parts can saturate, so each extra ampere adds less torque. Temperature can also change `K_t`. Brushless motors need a value of `K_t` that matches how their current is measured.

## Common mistakes

- Treating this as the torque at the shaft without subtracting friction.
- Mixing units, such as a `K_t` in N·cm/A.
- Using battery current for a motor with a speed controller. It can be different from the winding current.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electric motors](../electric_motors.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [Motor back-EMF](../motor_back_emf/motor_back_emf.md)
- **Used in results:** [Motor with propeller: full-power thrust](../../../../objects/motor_with_propeller/results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)
- **Related:** [Propeller torque](../../../fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Resistive heating](../../circuits/resistive_heating/resistive_heating.md), [Motor shaft torque](../motor_shaft_torque/motor_shaft_torque.md), [Torque on a current loop in a magnetic field](../../magnetism/dipole_torque/dipole_torque.md), [Magnetic force on a wire](../../magnetism/magnetic_force_on_wire/magnetic_force_on_wire.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md), [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md), [Motor](../../../../objects/motor/motor.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://ocw.mit.edu/courses/2-12-introduction-to-robotics-fall-2005/9158f91fc935aae58345446fc110f6e7_chapter2.pdf>: Equation 2.1.1: motor torque is proportional to current, and what affects the torque constant
<!-- END GENERATED: links -->
