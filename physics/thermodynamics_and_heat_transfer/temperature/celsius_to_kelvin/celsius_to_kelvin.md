---
tags: [rule, definition]
---

# Celsius to kelvin

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
T_K = T_C + 273.15
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T_K` | temperature in kelvin | `K` |
| `T_C` | temperature in degrees Celsius | `degC` |

- **Conditions:** `T_K > 0`
- **Assumes:** both describe the same temperature
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Kelvin starts at absolute zero, the lowest possible limit for temperature. One kelvin is the same **size** as one degree Celsius, so a temperature difference has the same value in both.

## Worked example

A room at 20 °C is at `20 + 273.15 = 293.15 K` (made-up value).

## When it works

Use kelvin in gas laws, radiation, entropy and efficiency limits. For temperature **differences**, either unit works.

## Common mistakes

- Using Celsius in the ideal gas law or the Stefan–Boltzmann law.
- Adding 273.15 to a temperature difference.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Temperature](../temperature.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md), [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Related:** [Entropy change at constant temperature](../../entropy/entropy_change/entropy_change.md), [Ideal gas law](../../gases/ideal_gas_law/ideal_gas_law.md), [Stefan–Boltzmann law](../../thermal_radiation/stefan_boltzmann_law/stefan_boltzmann_law.md)
- **Situations:** [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/1-2-thermometers-and-temperature-scales>: Converting between Celsius and kelvin
<!-- END GENERATED: links -->
