---
tags: [rule, definition]
---

# Electrical power

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
P = V * i
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | electrical power | `W` |
| `V` | voltage across the part | `V` |
| `i` | current through the part | `A` |

- **Assumes:** voltage and current are measured on the same part at the same moment
- **Doesn't apply to:** average AC power, if you only multiply the RMS values
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Electrical power is how quickly electrical energy is transferred. If current enters the end with the higher voltage, the part takes in this power.

## Worked example

A part has 12 V across it and 2.0 A through it (made-up values). Its power is `12 × 2.0 = 24 W`, so it takes in 24 J of energy each second.

## When it works

It works for any electrical part at a given moment. If voltage or current changes, this gives the power only at that moment. For alternating current, multiplying the RMS voltage and current doesn't always give the average power.

## Common mistakes

- Multiplying the battery voltage by the current without checking the voltage across the part.
- Assuming all the power becomes heat. A motor turns some of it into motion.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [Resistive heating](../resistive_heating/resistive_heating.md), [Motor back-EMF](../../electric_motors/motor_back_emf/motor_back_emf.md)
- **Related:** [Ohm's law](../ohms_law/ohms_law.md), [Energy stored in an inductor](../../induction/inductor_energy/inductor_energy.md)
- **Situations:** [Battery-powered LED light: On](../../../../objects/led_light/situations/led_light_on.md), [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md)
- **Objects:** [Battery-powered LED light](../../../../objects/led_light/led_light.md), [Motor](../../../../objects/motor/motor.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/9-5-electrical-energy-and-power>: Electrical power as current times voltage
<!-- END GENERATED: links -->
