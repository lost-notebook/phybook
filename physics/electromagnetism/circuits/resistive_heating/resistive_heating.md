---
tags: [rule, derived]
---

# Resistive heating

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P = i**2 * R
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | heating power in the resistance | `W` |
| `i` | current through the resistance | `A` |
| `R` | resistance | `ohm` |

- **Conditions:** `R > 0`
- **Assumes:** the resistance follows Ohm's law; all the electrical power in the resistance becomes heat
- **Doesn't apply to:** parts that don't follow Ohm's law; all the power used by a motor
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Current heats up anything with resistance, such as motor windings. If the resistance stays the same, doubling the current gives **four times** the heating.

## Worked example

A motor winding has a resistance of 0.050 Ω, and 10 A flows through it (made-up values). Its heating power is `10² × 0.050 = 5.0 W`.

## When it works

Use it for resistors, wires and motor windings. For windings, use the voltage across their **resistance** in the proof, not across the whole motor. Resistance can rise as windings heat up. A motor also has other losses, such as friction. For alternating current, use the RMS current to find the average heating in a constant resistance.

## Common mistakes

- Using the whole motor's voltage with `V²/R`.
- Treating this as the motor's total power or all of its losses.
- Forgetting to square the current.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Also in:** [Thermodynamics and heat transfer](../../../thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md), [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Builds on:** [Ohm's law](../ohms_law/ohms_law.md), [Electrical power](../electrical_power/electrical_power.md)
- **Related:** [DC motor torque](../../electric_motors/dc_motor_torque/dc_motor_torque.md)
- **Situations:** [Battery-powered LED light: On](../../../../objects/led_light/situations/led_light_on.md), [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md), [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md)
- **Objects:** [Battery-powered LED light](../../../../objects/led_light/led_light.md), [Motor](../../../../objects/motor/motor.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/9-5-electrical-energy-and-power>: Power in a resistor as current squared times resistance
<!-- END GENERATED: links -->
