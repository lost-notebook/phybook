---
tags: [rule, experimental]
---

# Ohm's law

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
V = i * R
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V` | voltage across the resistor | `V` |
| `i` | current through the resistor | `A` |
| `R` | resistance | `ohm` |

- **Conditions:** `R > 0`
- **Assumes:** resistance doesn't change with voltage or current; constant temperature
- **Doesn't apply to:** diodes and other parts that don't follow this law; a whole spinning motor
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

For many materials, voltage and current rise in step: doubling the voltage doubles the current. Resistance tells you how much voltage is needed for each ampere of current. This comes from experiments, and **not everything follows it**.

## Worked example

A current of 2.0 A flows through a 3.0 Ω resistor (made-up values). The voltage across it is `2.0 × 3.0 = 6.0 V`.

## When it works

It works for resistors and many metals at a steady temperature. It doesn't work for diodes. If a part heats up, its resistance can change.

## Common mistakes

- Using the battery voltage when it isn't all across the resistor.
- Using it for a whole spinning motor. A motor also produces its own opposing voltage, called back-EMF.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [Resistors in parallel](../parallel_resistors/parallel_resistors.md), [RC circuit charging](../rc_charging/rc_charging.md), [Resistive heating](../resistive_heating/resistive_heating.md), [RL circuit switching on](../rl_current/rl_current.md), [Resistors in series](../series_resistors/series_resistors.md), [Voltage divider](../voltage_divider/voltage_divider.md), [DC motor voltage at steady current](../../electric_motors/motor_voltage_balance/motor_voltage_balance.md)
- **Used in results:** [LED light: series resistor](../../../../objects/led_light/results/led_light_resistor/led_light_resistor.md)
- **Related:** [Drude conductivity](../../../condensed_matter/electron_bands/drude_conductivity/drude_conductivity.md), [Conductance of a perfect nanowire](../../../condensed_matter/nanoscale_physics/conductance_quantum/conductance_quantum.md), [Battery voltage under load](../../batteries/battery_terminal_voltage/battery_terminal_voltage.md), [Electrical power](../electrical_power/electrical_power.md), [AC impedance of a series RLC circuit](../rlc_impedance/rlc_impedance.md), [Thermal resistance](../../../thermodynamics_and_heat_transfer/conduction/thermal_resistance/thermal_resistance.md)
- **Situations:** [Battery-powered LED light: On](../../../../objects/led_light/situations/led_light_on.md)
- **Objects:** [Battery-powered LED light](../../../../objects/led_light/led_light.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/9-4-ohms-law>: The formula, why it's based on experiments, and examples that don't follow it
<!-- END GENERATED: links -->
