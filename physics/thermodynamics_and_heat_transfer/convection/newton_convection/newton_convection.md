---
tags: [rule, experimental]
---

# Convection (Newton's law of cooling)

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
q = h * A * (T_s - T_f)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `q` | heat flow from the surface to the fluid | `W` |
| `h` | measured convection coefficient | `W/(m^2*K)` |
| `A` | surface area | `m^2` |
| `T_s` | surface temperature | `K` |
| `T_f` | fluid temperature away from the surface | `K` |

- **Conditions:** `h > 0`; `A > 0`
- **Assumes:** h is a suitable average for this surface and flow; the surface is at one temperature
- **Doesn't apply to:** conditions that don't match h
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A moving fluid, such as air, carries heat away from a surface. Faster flow usually increases `h`. If the fluid is warmer than the surface, `q` is negative and heat flows **into** the surface.

## Worked example

A 0.050 m² surface is 40 K warmer than the air, with `h = 10 W/(m²·K)` (made-up values). It loses `10 × 0.050 × 40 = 20 W` by convection.

## When it works

The hard part is choosing `h`. It depends on the fluid, flow speed, shape and sometimes the temperature difference. Radiation is separate unless it's already included in `h`.

## Common mistakes

- Treating `h` as a fixed property of the material.
- Adding radiation when the measured `h` already includes it.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Convection](../convection.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Used to derive:** [Cooling over time](../newton_cooling/newton_cooling.md)
- **Related:** [Biot number](../biot_number/biot_number.md)
- **Situations:** [Cup of tea: Cooling in a covered cup](../../../../objects/cup_of_tea/situations/cup_of_tea_cooling.md), [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md), [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Cup of tea](../../../../objects/cup_of_tea/cup_of_tea.md), [Gas stove](../../../../objects/gas_stove/gas_stove.md), [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node121.html>: Convection heat transfer and its coefficient
- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node123.html>: Conduction and convection together
<!-- END GENERATED: links -->
