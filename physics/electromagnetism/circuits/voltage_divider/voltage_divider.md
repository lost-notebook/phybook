---
tags: [rule, derived]
---

# Voltage divider

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
V_out = V_in * R_2 / (R_1 + R_2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_out` | voltage across resistor 2 | `V` |
| `V_in` | voltage across both resistors | `V` |
| `R_1` | resistance of resistor 1 | `ohm` |
| `R_2` | resistance of resistor 2 | `ohm` |

- **Conditions:** `R_1 > 0`; `R_2 > 0`
- **Assumes:** almost no current is drawn from the output; both resistors follow Ohm's law
- **Doesn't apply to:** outputs that draw significant current
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Two resistors in series share the input voltage in proportion to their resistances. This is often used to lower a voltage for a sensor or input pin.

## Worked example

With an input of 12 V, `R_1 = 20 kΩ` and `R_2 = 10 kΩ`, the output is `12 × 10 / 30 = 4.0 V` (made-up values).

## When it works

Use it when whatever you connect to the output draws very little current. If it draws more, **the output voltage drops**. A voltage divider isn't a good power supply.

## Common mistakes

- Powering a motor or bright LED from a voltage divider.
- Swapping the two resistors.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Resistors in series](../series_resistors/series_resistors.md), [Ohm's law](../ohms_law/ohms_law.md)
- **Used to derive:** [Non-inverting op-amp](../../electronics/op_amp_gain/op_amp_gain.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/10-2-resistors-in-series-and-parallel>: Voltage across resistors in series
<!-- END GENERATED: links -->
