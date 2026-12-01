---
tags: [rule, derived]
---

# Resistors in series

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
R_eq = R_1 + R_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R_eq` | total resistance | `ohm` |
| `R_1` | resistance of resistor 1 | `ohm` |
| `R_2` | resistance of resistor 2 | `ohm` |

- **Conditions:** `R_1 > 0`; `R_2 > 0`
- **Assumes:** the same current flows through both resistors; both resistors follow Ohm's law
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Resistors one after another carry the same current, so their resistances add up.

## Worked example

Resistors of 100 Ω and 220 Ω in series have a total resistance of 320 Ω (made-up values).

## When it works

Use it only when there's no branch between the resistors. Keep adding if there are more.

## Common mistakes

- Using it when another path branches off between the resistors.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Kirchhoff's voltage law](../kirchhoff_voltage_law/kirchhoff_voltage_law.md), [Ohm's law](../ohms_law/ohms_law.md)
- **Used to derive:** [Voltage divider](../voltage_divider/voltage_divider.md)
- **Related:** [Thermal resistances in series](../../../thermodynamics_and_heat_transfer/conduction/series_thermal_resistance/series_thermal_resistance.md), [Resistors in parallel](../parallel_resistors/parallel_resistors.md)
- **Situations:** [Battery-powered LED light: On](../../../../objects/led_light/situations/led_light_on.md)
- **Objects:** [Battery-powered LED light](../../../../objects/led_light/led_light.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/10-2-resistors-in-series-and-parallel>: Resistors in series
<!-- END GENERATED: links -->
