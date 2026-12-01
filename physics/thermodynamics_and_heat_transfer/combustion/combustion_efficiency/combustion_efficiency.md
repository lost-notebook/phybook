---
tags: [rule, definition]
---

# Combustion efficiency

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
eta_c = Q_r / Q_max
```

| Symbol | Meaning | Unit |
|---|---|---|
| `eta_c` | combustion efficiency, where 1 is 100% | none |
| `Q_r` | heat actually released | `J` |
| `Q_max` | heat from complete burning of the same fuel | `J` |

- **Conditions:** `Q_r >= 0`; `Q_max > 0`
- **Assumes:** both values use the same kind of heating value
- **Doesn't apply to:** safety decisions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This shows how completely fuel burns. The **heating efficiency** of a stove also includes heat that escapes to the room.

## Worked example

Fuel could release 50 000 J but releases only 49 000 J (made-up values). Its combustion efficiency is `49000 / 50000 = 0.98`.

## When it works

Use the same kind of heating value throughout. An efficient burner can still make dangerous carbon monoxide.

## Common mistakes

- Treating it as the efficiency of heating a pan.
- Using it to decide whether an appliance is safe.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Combustion](../combustion.md)
- **Fields:** [Combustion Physics](../../../../fields/field_combustion_physics.md)
- **Related:** [Heat from burning fuel](../combustion_heat/combustion_heat.md)
- **Situations:** [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md)
- **Objects:** [Gas stove](../../../../objects/gas_stove/gas_stove.md)

## Sources

- <https://ocw.mit.edu/courses/2-60j-fundamentals-of-advanced-energy-conversion-spring-2020/14a05eef6de3152e00ec832f9d72e903_MIT2_60s20_lec5.pdf>: Heat released by combustion and the fuel heating value
<!-- END GENERATED: links -->
