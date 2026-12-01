---
tags: [rule, derived]
---

# Simple ideal flame temperature

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T_ad = T_0 + q_f / ((1 + AF) * c_p)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T_ad` | ideal flame temperature | `K` |
| `T_0` | starting temperature | `K` |
| `q_f` | lower heating value of the fuel | `J/kg` |
| `AF` | air–fuel ratio by mass | none |
| `c_p` | average specific heat of the products | `J/(kg*K)` |

- **Conditions:** `T_0 > 0`; `q_f > 0`; `AF > 0`; `c_p > 0`
- **Assumes:** constant pressure with no heat lost and no work except expansion; exactly enough or extra air, so all the fuel burns; constant average specific heat; hot molecules don't break apart; fuel and air start near the heating value's reference temperature
- **Doesn't apply to:** mixtures with too much fuel; accurate flame temperatures
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If no heat escapes, the fuel's energy heats the burned gases. Extra air makes the flame cooler because there's more gas to heat. **This simple formula usually gives a temperature that's too high**, because hot molecules can break apart. Lean balances the heat released with the heat needed to warm the gases.

## Worked example

Methane with `q_f = 5.0 × 10⁷ J/kg`, `AF = 17.2` and `c_p = 1300 J/(kg·K)` starts at 298 K. This gives `298 + 5.0 × 10⁷ / ((1 + 17.2) × 1300) ≈ 2410 K` (approximate values). A more accurate value is about 2230 K.

## When it works

Use it as a rough estimate with exactly enough or extra air. Accurate values must include molecules breaking apart and specific heat changing with temperature. It doesn't work when there's too much fuel.

## Common mistakes

- Using it for a mixture with too much fuel.
- Using cold air's specific heat for the hot gases.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Combustion](../combustion.md)
- **Fields:** [Combustion Physics](../../../../fields/field_combustion_physics.md)
- **Builds on:** [Air–fuel ratio](../air_fuel_ratio/air_fuel_ratio.md), [Heat from burning fuel](../combustion_heat/combustion_heat.md), [Heat needed to change temperature](../../temperature/specific_heat/specific_heat.md)
- **Related:** [Equivalence ratio](../equivalence_ratio/equivalence_ratio.md)
- **Situations:** [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md)
- **Objects:** [Gas stove](../../../../objects/gas_stove/gas_stove.md)

## Sources

- <https://ocw.mit.edu/courses/2-60j-fundamentals-of-advanced-energy-conversion-spring-2020/14a05eef6de3152e00ec832f9d72e903_MIT2_60s20_lec5.pdf>: Adiabatic flame temperature and the energy balance of burning
<!-- END GENERATED: links -->
