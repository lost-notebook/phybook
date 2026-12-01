---
tags: [rule, derived]
---

# RL circuit switching on

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
i = (V_0 / R) * (1 - exp(-t * R / L))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `i` | current at time t | `A` |
| `V_0` | constant supply voltage | `V` |
| `R` | resistance | `ohm` |
| `t` | time since the supply was connected | `s` |
| `L` | inductance | `H` |

- **Conditions:** `t >= 0`; `R > 0`; `L > 0`
- **Assumes:** current starts at zero; constant supply voltage, resistance and inductance; resistor and inductor are in series
- **Doesn't apply to:** a spinning motor without back-EMF; current that doesn't start at zero
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An inductor stops the current from changing instantly. The current rises towards `V_0/R`, reaching about 63% of it after a time of `L/R`. Motor windings behave like this too. Lean proves it with calculus.

## Worked example

With `V_0 = 12 V`, `R = 6.0 Ω` and `L = 0.060 H`, `L/R = 0.010 s`. After 0.010 s, the current is `2.0 × (1 − e⁻¹) ≈ 1.3 A` (made-up values).

## When it works

Use it when the current starts at zero. For a spinning motor, include back-EMF as well. **Opening the circuit suddenly can create a dangerous voltage.**

## Common mistakes

- Expecting full current as soon as it's switched on.
- Using it for a spinning motor without back-EMF.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Ohm's law](../ohms_law/ohms_law.md), [Inductance](../../induction/inductance/inductance.md), [Kirchhoff's voltage law](../kirchhoff_voltage_law/kirchhoff_voltage_law.md)
- **Related:** [RC circuit charging](../rc_charging/rc_charging.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/14-4-rl-circuits>: Current in an RL circuit after it is switched on
<!-- END GENERATED: links -->
