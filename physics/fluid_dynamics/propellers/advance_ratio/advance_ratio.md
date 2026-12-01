---
tags: [rule, definition]
---

# Propeller advance ratio

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
J_p = v / (n * D)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `J_p` | advance ratio | none |
| `v` | airspeed along the propeller shaft | `m/s` |
| `n` | spin speed, in turns per second | `rev/s` |
| `D` | propeller diameter | `m` |

- **Conditions:** `n > 0`; `D > 0`
- **Assumes:** air arrives straight along the shaft
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Advance ratio compares forward speed with spin speed. Propeller coefficients usually change with it, so test data often lists them together.

## Worked example

A 0.30 m propeller spins at 100 turns per second and moves forward at 15 m/s (made-up values). Its advance ratio is `15 / (100 × 0.30) = 0.50`.

## When it works

It's 0 in hover or when stationary in still air. Some sources define it using angular speed instead.

## Common mistakes

- Using RPM for `n`.
- Mixing this with a source that uses angular speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Propellers](../propellers.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Used to derive:** [Propeller efficiency](../propeller_efficiency/propeller_efficiency.md)
- **Related:** [Propeller thrust](../propeller_thrust/propeller_thrust.md), [Propeller torque](../propeller_torque/propeller_torque.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Advance ratio for propeller data
<!-- END GENERATED: links -->
