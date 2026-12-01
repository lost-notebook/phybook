---
tags: [result, derived]
---

# LED light: series resistor

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
R = (V_s - V_led) / i
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R` | series resistance needed | `ohm` |
| `V_s` | battery voltage while the light is on | `V` |
| `V_led` | LED voltage at the chosen current | `V` |
| `i` | chosen LED current | `A` |

- **Conditions:** `i > 0`; `V_s > V_led`
- **Assumes:** one LED and one resistor in series; steady current; V_s and V_led apply at current i; the resistor follows Ohm's law
- **Doesn't apply to:** LEDs in parallel sharing one resistor
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the resistance that limits the LED to your chosen current. The resistor takes the voltage the LED doesn't use.

## Worked example

A 9.0 V battery powers an LED that drops 2.0 V at 0.010 A (made-up values). The resistor needed is `(9.0 − 2.0) / 0.010 = 700 Ω`. Its heating is `0.010² × 700 = 0.070 W`.

## When it works

Choose the next **larger** standard resistor, and make sure it can handle the heating. Check the current again for a fresh battery, because its voltage is higher. The battery voltage must be higher than the LED voltage.

## Common mistakes

- Using mA without converting to amperes.
- Choosing a smaller resistor, which raises the current.
- Using one resistor for several LEDs in parallel. They may not share the current equally.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Battery-powered LED light](../../led_light.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Ohm's law](../../../../physics/electromagnetism/circuits/ohms_law/ohms_law.md), [Kirchhoff's voltage law](../../../../physics/electromagnetism/circuits/kirchhoff_voltage_law/kirchhoff_voltage_law.md)
- **Situations:** [Battery-powered LED light: On](../../situations/led_light_on.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/10-3-kirchhoffs-rules>: Adding voltages around a loop
- <https://openstax.org/books/university-physics-volume-2/pages/9-4-ohms-law>: Ohm's law for a resistor
<!-- END GENERATED: links -->
