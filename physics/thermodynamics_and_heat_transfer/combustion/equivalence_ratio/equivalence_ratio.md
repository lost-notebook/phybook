---
tags: [rule, definition]
---

# Equivalence ratio

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
phi = AF_st / AF
```

| Symbol | Meaning | Unit |
|---|---|---|
| `phi` | equivalence ratio | none |
| `AF_st` | air–fuel ratio for exactly enough air | none |
| `AF` | actual air–fuel ratio | none |

- **Conditions:** `AF_st > 0`; `AF > 0`
- **Assumes:** both ratios are by mass, or both are by moles
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This shows whether a mixture has enough air. With `φ = 1`, there's exactly enough. Below 1, there's **extra air** (a lean mixture). Above 1, there's **extra fuel** (a rich mixture).

## Worked example

A fuel needs an air–fuel ratio of 17.2, but its mixture has a ratio of 20 (made-up values). So `φ = 17.2 / 20 = 0.86`, which is lean.

## When it works

Having enough air overall doesn't mean the fuel burns completely. Poor mixing can still leave unburned fuel and carbon monoxide.

## Common mistakes

- Turning the ratio upside down. Some sources use `λ = 1/φ` instead.
- Thinking `φ ≤ 1` means no carbon monoxide.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Combustion](../combustion.md)
- **Fields:** [Combustion Physics](../../../../fields/field_combustion_physics.md)
- **Related:** [Air–fuel ratio](../air_fuel_ratio/air_fuel_ratio.md), [Air needed to burn a hydrocarbon](../hydrocarbon_air_need/hydrocarbon_air_need.md), [Simple ideal flame temperature](../simple_flame_temperature/simple_flame_temperature.md)
- **Situations:** [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md)
- **Objects:** [Gas stove](../../../../objects/gas_stove/gas_stove.md)

## Sources

- <https://ocw.mit.edu/courses/2-60j-fundamentals-of-advanced-energy-conversion-spring-2020/14a05eef6de3152e00ec832f9d72e903_MIT2_60s20_lec5.pdf>: Equivalence ratio and excess air
<!-- END GENERATED: links -->
