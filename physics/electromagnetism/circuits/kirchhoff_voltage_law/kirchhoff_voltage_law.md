---
tags: [rule, law]
---

# Kirchhoff's voltage law

<!-- BEGIN GENERATED: facts -->
**Law**

```text
sum of all voltage rises around a loop = 0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_j` | voltage rise across part j, negative if it's a drop | `V` |

- **Assumes:** no changing magnetic flux through the loop, except inside parts that already include its effect
- **Doesn't apply to:** loops with changing magnetic flux
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If you go all the way around a circuit loop, the voltage rises and drops cancel out. You end at the same voltage you started at.

## Worked example

A 12 V battery is connected to two parts in series (made-up values). If one has a 5.0 V drop, the other must have a 7.0 V drop.

## When it works

Use one direction around the whole loop. A changing magnetic field through the loop needs Faraday's law.

## Common mistakes

- Changing direction partway around the loop.
- Using the wrong sign for a battery or resistor.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [RC circuit charging](../rc_charging/rc_charging.md), [RL circuit switching on](../rl_current/rl_current.md), [Resistors in series](../series_resistors/series_resistors.md), [DC motor voltage at steady current](../../electric_motors/motor_voltage_balance/motor_voltage_balance.md)
- **Used in results:** [LED light: series resistor](../../../../objects/led_light/results/led_light_resistor/led_light_resistor.md)
- **Related:** [Voltage](../../electrostatics/voltage/voltage.md)
- **Situations:** [Battery-powered LED light: On](../../../../objects/led_light/situations/led_light_on.md)
- **Objects:** [Battery-powered LED light](../../../../objects/led_light/led_light.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/10-3-kirchhoffs-rules>: Kirchhoff's loop rule
<!-- END GENERATED: links -->
