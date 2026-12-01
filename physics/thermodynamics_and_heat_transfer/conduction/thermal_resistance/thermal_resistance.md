---
tags: [rule, definition]
---

# Thermal resistance

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
R_t = dT / q
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R_t` | thermal resistance | `K/W` |
| `dT` | temperature difference | `K` |
| `q` | heat flow | `W` |

- **Conditions:** `dT > 0`; `q > 0`
- **Assumes:** steady heat flow; the same heat flows all the way along the path
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Thermal resistance is the temperature difference needed for each watt of heat flow. Good insulation has a high thermal resistance. It works much like electrical resistance.

## Worked example

A heat sink is 20 K warmer than the air while it releases 10 W (made-up values). Its thermal resistance to the air is `20 / 10 = 2.0 K/W`.

## When it works

Use it for steady heat flow. Thermal resistance may change with temperature, especially when radiation or natural convection matters.

## Common mistakes

- Mixing it up with an insulation R-value, which is for each square metre or square foot.
- Using the temperature itself instead of the **difference**.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Conduction](../conduction.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [Thermal resistances in series](../series_thermal_resistance/series_thermal_resistance.md), [Thermal resistance of a flat wall](../wall_thermal_resistance/wall_thermal_resistance.md)
- **Related:** [Ohm's law](../../../electromagnetism/circuits/ohms_law/ohms_law.md)
- **Situations:** [Cup of tea: Cooling in a covered cup](../../../../objects/cup_of_tea/situations/cup_of_tea_cooling.md), [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Cup of tea](../../../../objects/cup_of_tea/cup_of_tea.md), [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node118.html>: Thermal resistance and its similarity to electrical resistance
<!-- END GENERATED: links -->
