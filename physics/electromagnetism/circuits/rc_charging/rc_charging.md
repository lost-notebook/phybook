---
tags: [rule, derived]
---

# RC circuit charging

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v = V_0 * (1 - exp(-t / (R * C)))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | capacitor voltage at time t | `V` |
| `V_0` | constant supply voltage | `V` |
| `t` | time since the supply was connected | `s` |
| `R` | resistance | `ohm` |
| `C` | capacitance | `F` |

- **Conditions:** `t >= 0`; `R > 0`; `C > 0`
- **Assumes:** capacitor starts at zero volts; constant supply voltage, resistance and capacitance; resistor and capacitor are in series
- **Doesn't apply to:** a capacitor that starts charged
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A capacitor charges quickly at first, then more slowly. After a time of `RC`, it reaches about 63% of the supply voltage. Lean proves this with calculus. At every moment, the supply voltage is shared between the resistor and the capacitor, and the current is `i = C dv/dt`.

## Worked example

With `V_0 = 12 V`, `R = 10 kΩ` and `C = 100 µF`, `RC = 1.0 s`. After 1.0 s, the capacitor is at `12 × (1 − e⁻¹) ≈ 7.6 V` (made-up values).

## When it works

Use it for a capacitor that starts at zero volts. If it doesn't, the formula needs its starting voltage. The resistance must include the supply's own resistance if it matters.

## Common mistakes

- Using kΩ or µF without converting to Ω and F.
- Expecting it to be fully charged after `RC`. It's about 99% charged after `5RC`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Ohm's law](../ohms_law/ohms_law.md), [Kirchhoff's voltage law](../kirchhoff_voltage_law/kirchhoff_voltage_law.md)
- **Related:** [Capacitance](../../electrostatics/capacitance/capacitance.md), [Cooling over time](../../../thermodynamics_and_heat_transfer/convection/newton_cooling/newton_cooling.md), [RL circuit switching on](../rl_current/rl_current.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/10-5-rc-circuits>: Voltage of a charging capacitor
<!-- END GENERATED: links -->
