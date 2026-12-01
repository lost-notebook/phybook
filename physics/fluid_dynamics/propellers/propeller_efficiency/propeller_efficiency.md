---
tags: [rule, derived]
---

# Propeller efficiency

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
eta = J_p * C_T / (2 * pi * C_Q)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `eta` | propeller efficiency | none |
| `J_p` | advance ratio | none |
| `C_T` | thrust coefficient at this advance ratio | none |
| `C_Q` | torque coefficient at this advance ratio | none |

- **Conditions:** `J_p > 0`; `C_T > 0`; `C_Q > 0`
- **Assumes:** moving forward, with air arriving straight along the shaft; positive thrust; all values match the same conditions
- **Doesn't apply to:** hover
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the fraction of **shaft power** that pushes the vehicle forward. Lean divides useful power, `T v`, by shaft power, `Q ω`. Diameter, air density and spin speed cancel out.

## Worked example

With `J_p = 0.50`, `C_T = 0.080` and `C_Q = 0.0090`, the efficiency is `0.50 × 0.080 / (2π × 0.0090) ≈ 0.71` (made-up values).

## When it works

Use coefficients measured at this advance ratio. In hover, it's zero because the propeller isn't moving forward. Use the figure of merit instead.

## Common mistakes

- Using hover coefficients in forward flight.
- Thinking zero efficiency in hover means there's no thrust.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Propellers](../propellers.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Propeller advance ratio](../advance_ratio/advance_ratio.md), [Propeller thrust](../propeller_thrust/propeller_thrust.md), [Propeller torque](../propeller_torque/propeller_torque.md), [Angular speed from turns per second](../../../classical_mechanics/rotational_motion/spin_rate/spin_rate.md), [Power from a moving force](../../../classical_mechanics/energy/mechanical_power/mechanical_power.md), [Rotational power](../../../classical_mechanics/rotational_motion/rotational_power/rotational_power.md)
- **Related:** [Rotor figure of merit](../../rotor_momentum_theory/figure_of_merit/figure_of_merit.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Propeller efficiency from the advance ratio and coefficients
<!-- END GENERATED: links -->
