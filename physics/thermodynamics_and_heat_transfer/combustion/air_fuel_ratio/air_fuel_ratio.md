---
tags: [rule, definition]
---

# Air–fuel ratio

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
AF = m_a / m_f
```

| Symbol | Meaning | Unit |
|---|---|---|
| `AF` | air–fuel ratio by mass | none |
| `m_a` | mass of air | `kg` |
| `m_f` | mass of fuel | `kg` |

- **Conditions:** `m_a >= 0`; `m_f > 0`
- **Assumes:** both masses are for the same mixture
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the mass of air for each kilogram of fuel.

## Worked example

A burner uses 34 g of air for 2.0 g of gas (made-up values). Its air–fuel ratio is `34 / 2.0 = 17`.

## When it works

Some sources use moles instead of mass, which gives a different number.

## Common mistakes

- Mixing ratios by mass and by moles.
- Mixing up air–fuel and fuel–air ratios.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Combustion](../combustion.md)
- **Fields:** [Combustion Physics](../../../../fields/field_combustion_physics.md)
- **Used to derive:** [Air needed to burn a hydrocarbon](../hydrocarbon_air_need/hydrocarbon_air_need.md), [Simple ideal flame temperature](../simple_flame_temperature/simple_flame_temperature.md)
- **Related:** [Equivalence ratio](../equivalence_ratio/equivalence_ratio.md)
- **Situations:** [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md)
- **Objects:** [Gas stove](../../../../objects/gas_stove/gas_stove.md)

## Sources

- <https://ocw.mit.edu/courses/2-60j-fundamentals-of-advanced-energy-conversion-spring-2020/14a05eef6de3152e00ec832f9d72e903_MIT2_60s20_lec5.pdf>: Air–fuel ratios by mass and by moles
<!-- END GENERATED: links -->
