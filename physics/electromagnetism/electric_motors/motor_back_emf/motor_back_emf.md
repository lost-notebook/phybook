---
tags: [rule, derived]
---

# Motor back-EMF

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E_b = K_t * omega
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_b` | back-EMF, the opposing voltage made by the motor | `V` |
| `K_t` | torque constant | `N*m/A` |
| `omega` | angular speed | `rad/s` |

- **Conditions:** `K_t > 0`
- **Assumes:** simple DC motor; constant K_t; electrical power E_b × i all becomes mechanical power, before friction
- **Doesn't apply to:** motors without a constant K_t
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A spinning motor also acts as a generator. It makes a voltage that opposes the battery, called **back-EMF**. The faster it spins, the larger this voltage becomes.

Lean uses a power balance, `E_b i = τ ω`, to prove that in SI units the same constant gives both the torque and the back-EMF.

## Worked example

A motor with `K_t = 0.020 N·m/A` spins at 400 rad/s (made-up values). Its back-EMF is `0.020 × 400 = 8.0 V`.

## When it works

Use SI units for a simple DC motor. Motor speed is often listed as KV, in RPM per volt. To convert it, use `K_t = 60 / (2π × KV)`. Brushless motors also need current and voltage defined in a matching way.

## Common mistakes

- Using RPM instead of rad/s.
- Using a motor's KV as its torque constant.
- Leaving out back-EMF when the motor is spinning.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electric motors](../electric_motors.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md), [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Builds on:** [DC motor torque](../dc_motor_torque/dc_motor_torque.md), [Electrical power](../../circuits/electrical_power/electrical_power.md), [Rotational power](../../../classical_mechanics/rotational_motion/rotational_power/rotational_power.md)
- **Used in results:** [Motor: steady current](../../../../objects/motor/results/motor_steady_current/motor_steady_current.md), [Motor with propeller: full-power thrust](../../../../objects/motor_with_propeller/results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)
- **Related:** [Angular speed from turns per second](../../../classical_mechanics/rotational_motion/spin_rate/spin_rate.md), [DC motor voltage at steady current](../motor_voltage_balance/motor_voltage_balance.md), [Voltage across a moving rod](../../induction/motional_emf/motional_emf.md)
- **Situations:** [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md)
- **Objects:** [Motor](../../../../objects/motor/motor.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://ocw.mit.edu/courses/2-12-introduction-to-robotics-fall-2005/9158f91fc935aae58345446fc110f6e7_chapter2.pdf>: Equations 2.1.1–2.1.3: torque, power balance and back-EMF
<!-- END GENERATED: links -->
