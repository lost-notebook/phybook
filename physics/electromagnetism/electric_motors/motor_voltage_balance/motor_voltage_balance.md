---
tags: [rule, derived]
---

# DC motor voltage at steady current

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
V = i * R + E_b
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V` | voltage across the motor | `V` |
| `i` | steady current through the windings | `A` |
| `R` | winding resistance | `ohm` |
| `E_b` | back-EMF | `V` |

- **Conditions:** `R > 0`
- **Assumes:** simple DC motor; steady current, so winding inductance has no effect; resistance includes brushes and wires up to where V is measured; the resistance follows Ohm's law
- **Doesn't apply to:** rapidly changing current
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The voltage across a motor does two things: it pushes current through the windings' resistance and balances back-EMF. As the motor speeds up, back-EMF rises, so **the current drops** if the supply voltage stays the same.

## Worked example

A motor has 12 V across it, 8.0 V of back-EMF and a resistance of 0.40 Ω (made-up values). Its current is `(12 − 8.0) / 0.40 = 10 A`.

## When it works

Use it when current is steady. If current is changing, include the winding's inductance. With a speed controller, use the average voltage across the **motor**.

## Common mistakes

- Finding the current with only `V/R` when the motor is spinning.
- Ignoring the high current when a motor is stuck. It can overheat quickly.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electric motors](../electric_motors.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Ohm's law](../../circuits/ohms_law/ohms_law.md), [Kirchhoff's voltage law](../../circuits/kirchhoff_voltage_law/kirchhoff_voltage_law.md)
- **Used in results:** [Motor: steady current](../../../../objects/motor/results/motor_steady_current/motor_steady_current.md), [Motor with propeller: full-power thrust](../../../../objects/motor_with_propeller/results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)
- **Related:** [Motor back-EMF](../motor_back_emf/motor_back_emf.md)
- **Situations:** [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md)
- **Objects:** [Motor](../../../../objects/motor/motor.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://ocw.mit.edu/courses/2-12-introduction-to-robotics-fall-2005/9158f91fc935aae58345446fc110f6e7_chapter2.pdf>: The DC motor circuit with winding resistance and back-EMF
<!-- END GENERATED: links -->
