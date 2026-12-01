---
tags: [result, derived]
---

# Cup of tea: cooling time

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
t = (m * c / (h * A)) * log((T_0 - T_f) / (T - T_f))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `t` | time needed | `s` |
| `m` | mass of the tea | `kg` |
| `c` | specific heat of the tea | `J/(kg*K)` |
| `h` | measured overall heat-loss coefficient | `W/(m^2*K)` |
| `A` | area used to find h | `m^2` |
| `T_0` | starting temperature | `K` |
| `T_f` | room temperature | `K` |
| `T` | target temperature | `K` |

- **Conditions:** `m > 0`; `c > 0`; `h > 0`; `A > 0`; `T > T_f`; `T_0 >= T`
- **Assumes:** stirred tea at one temperature; no evaporation; steady room temperature; constant overall heat-loss coefficient; heat stored in the cup can be ignored; target temperature is above room temperature
- **Doesn't apply to:** open cups with significant evaporation; cooling to exactly room temperature
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives how long the tea takes to cool to a chosen temperature. In this formula, `log` means the **natural logarithm** (ln). In this model, the tea never quite reaches room temperature.

## Worked example

Tea starts at 360 K in a room at 293 K. With `mc = 1000 J/K` and `hA = 0.50 W/K`, it takes `(1000 / 0.50) × ln(67 / 37) ≈ 1190 s` to reach 330 K, or about 20 minutes (made-up values).

## When it works

Use an overall coefficient measured for the **same covered cup**, over a similar temperature range. Evaporation makes an open cup cool faster.

## Common mistakes

- Using it for an open cup without allowing for evaporation.
- Asking when the tea will be exactly at room temperature.
- Using base-10 logarithms.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Cup of tea](../../cup_of_tea.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Builds on:** [Cooling over time](../../../../physics/thermodynamics_and_heat_transfer/convection/newton_cooling/newton_cooling.md)
- **Situations:** [Cup of tea: Cooling in a covered cup](../../situations/cup_of_tea_cooling.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node129.html>: An object cooling by convection, with one temperature throughout
<!-- END GENERATED: links -->
