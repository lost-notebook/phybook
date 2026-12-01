---
tags: [situation]
---

# Battery-powered LED light: On

<!-- BEGIN GENERATED: links -->
**Object:** [Battery-powered LED light](../led_light.md)

**Conditions:** steady current; battery, resistor and LED in series; battery voltage is higher than the LED voltage; every part is within its limits; only when using the ideal diode equation: ideal p–n junction, I_0 matches this LED and its temperature, no breakdown, and the LED's extra resistance and current produced by light can be ignored

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| resistor limiting the current | voltage drop in the direction of the current | [Ohm's law](../../../physics/electromagnetism/circuits/ohms_law/ohms_law.md) | – |
| LED | voltage drop in the direction of the current | [Ideal diode equation](../../../physics/electromagnetism/electronics/diode_equation/diode_equation.md) | – |
| battery | voltage rise in the direction of the current | [Battery voltage under load](../../../physics/electromagnetism/batteries/battery_terminal_voltage/battery_terminal_voltage.md) | – |

**Other rules:** [Kirchhoff's voltage law](../../../physics/electromagnetism/circuits/kirchhoff_voltage_law/kirchhoff_voltage_law.md), [Resistors in series](../../../physics/electromagnetism/circuits/series_resistors/series_resistors.md), [Electric current](../../../physics/electromagnetism/circuits/electric_current/electric_current.md), [Electrical power](../../../physics/electromagnetism/circuits/electrical_power/electrical_power.md), [Resistive heating](../../../physics/electromagnetism/circuits/resistive_heating/resistive_heating.md)

**Results:** [LED light: series resistor](../results/led_light_resistor/led_light_resistor.md)
<!-- END GENERATED: links -->

The same current flows through every part. The battery's voltage is shared by the resistor and LED. The resistor turns some energy into heat.

**Don't connect an ordinary LED straight to a battery.** Its current rises so quickly with voltage that it can be damaged. Use the LED voltage from its data sheet **at the current you choose**. The ideal diode equation explains this quick rise, but its simple form may not match a real LED well enough to choose a resistor.

**The ideal diode conditions above apply only when you use that equation.** The resistor result doesn't use it. It can still use the data sheet's LED voltage, if that voltage matches your chosen current.
