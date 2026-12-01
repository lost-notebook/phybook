---
tags: [rule, derived]
---

# Cooling over time

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T = T_f + (T_0 - T_f) * exp(-t * h * A / (m * c))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | temperature at time t | `K` |
| `T_f` | constant temperature of the surrounding fluid | `K` |
| `T_0` | starting temperature | `K` |
| `t` | time since the start | `s` |
| `h` | convection coefficient | `W/(m^2*K)` |
| `A` | surface area | `m^2` |
| `m` | mass | `kg` |
| `c` | specific heat | `J/(kg*K)` |

- **Conditions:** `t >= 0`; `h > 0`; `A > 0`; `m > 0`; `c > 0`
- **Assumes:** the object's temperature is the same throughout; constant fluid temperature; constant h, A, m and c; all the heat loss is included in h; no evaporation or change of state
- **Doesn't apply to:** significant evaporation; large objects with uneven temperatures; changing surroundings
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The bigger the temperature difference, the faster an object cools. The difference shrinks over time, so cooling slows down. Lean proves this from `m c T′ = −q`, which balances the object's energy at every moment, and the convection rule.

## Worked example

A drink starts at 360 K in a room at 293 K. With `hA = 0.50 W/K` and `mc = 1000 J/K`, its temperature after 1000 s is `293 + 67 × e^(−0.50) ≈ 334 K` (made-up values).

## When it works

Use it when the object stays at nearly the same temperature throughout. For solids, check that the Biot number is small. Stirring can help with liquids. It also works for warming.

Evaporation, radiation and natural convection can make the cooling pattern different.

## Common mistakes

- Expecting the temperature to drop by the same amount every minute.
- Ignoring evaporation from a hot, open drink.
- Using it for a large object that's still hot in the middle.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Convection](../convection.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Builds on:** [Convection (Newton's law of cooling)](../newton_convection/newton_convection.md)
- **Used in results:** [Cup of tea: cooling time](../../../../objects/cup_of_tea/results/cup_of_tea_cooling_time/cup_of_tea_cooling_time.md)
- **Related:** [Heat needed to change temperature](../../temperature/specific_heat/specific_heat.md), [Biot number](../biot_number/biot_number.md), [RC circuit charging](../../../electromagnetism/circuits/rc_charging/rc_charging.md)
- **Situations:** [Cup of tea: Cooling in a covered cup](../../../../objects/cup_of_tea/situations/cup_of_tea_cooling.md)
- **Objects:** [Cup of tea](../../../../objects/cup_of_tea/cup_of_tea.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node129.html>: An object cooling or warming by convection, with one temperature throughout
<!-- END GENERATED: links -->
