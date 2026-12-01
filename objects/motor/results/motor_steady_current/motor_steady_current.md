---
tags: [result, derived]
---

# Motor: steady current

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
i = (V - K_t * omega) / R
```

| Symbol | Meaning | Unit |
|---|---|---|
| `i` | current through the windings | `A` |
| `V` | voltage across the motor | `V` |
| `K_t` | torque constant | `N*m/A` |
| `omega` | angular speed | `rad/s` |
| `R` | winding resistance | `ohm` |

- **Conditions:** `R > 0`; `K_t > 0`
- **Assumes:** simple DC motor; steady current and speed; constant K_t and R
- **Doesn't apply to:** rapidly changing current
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives a motor's current from its voltage and speed. At the same voltage, a faster motor draws less current. A stuck motor draws the most.

## Worked example

A motor has 12 V across it, `K_t = 0.020 N·m/A` and `R = 0.40 Ω`, and it spins at 400 rad/s (made-up values). Its current is `(12 − 0.020 × 400) / 0.40 = 10 A`.

## When it works

Use the resistance at the motor's actual temperature, because windings have more resistance when hot. With a speed controller, battery current can be different from motor current.

## Common mistakes

- Using RPM instead of rad/s.
- Using a cold motor's resistance when the motor is hot.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Motor](../../motor.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Motor back-EMF](../../../../physics/electromagnetism/electric_motors/motor_back_emf/motor_back_emf.md), [DC motor voltage at steady current](../../../../physics/electromagnetism/electric_motors/motor_voltage_balance/motor_voltage_balance.md)
- **Situations:** [Motor: Running at a steady speed](../../situations/motor_running_steadily.md)

## Sources

- <https://ocw.mit.edu/courses/2-12-introduction-to-robotics-fall-2005/9158f91fc935aae58345446fc110f6e7_chapter2.pdf>: The DC motor circuit, torque and back-EMF
<!-- END GENERATED: links -->
