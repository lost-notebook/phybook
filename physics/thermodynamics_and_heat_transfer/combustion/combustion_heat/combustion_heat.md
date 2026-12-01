---
tags: [rule, experimental]
---

# Heat from burning fuel

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
Q = m_f * q_f
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | heat released by complete burning | `J` |
| `m_f` | mass of fuel | `kg` |
| `q_f` | measured heating value | `J/kg` |

- **Conditions:** `m_f >= 0`; `q_f > 0`
- **Assumes:** fuel burns completely; the heating value matches the fuel and conditions
- **Doesn't apply to:** incomplete burning
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A fuel's heating value is the heat released by each kilogram. The **higher** value includes heat from water vapour turning back into liquid. The **lower** value doesn't.

## Worked example

Burning 0.0010 kg of methane, with a lower heating value of `5.0 × 10⁷ J/kg`, releases `0.0010 × 5.0 × 10⁷ = 50 000 J` (made-up mass).

## When it works

Use the lower heating value if the water leaves as vapour. Real burners may not burn all the fuel.

## Common mistakes

- Mixing higher and lower heating values.
- Assuming all the heat reaches what you're heating.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Combustion](../combustion.md)
- **Fields:** [Combustion Physics](../../../../fields/field_combustion_physics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Used to derive:** [Simple ideal flame temperature](../simple_flame_temperature/simple_flame_temperature.md)
- **Related:** [Latent heat](../../phase_changes/latent_heat/latent_heat.md), [Combustion efficiency](../combustion_efficiency/combustion_efficiency.md)
- **Situations:** [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md)
- **Objects:** [Gas stove](../../../../objects/gas_stove/gas_stove.md)

## Sources

- <https://ocw.mit.edu/courses/2-60j-fundamentals-of-advanced-energy-conversion-spring-2020/14a05eef6de3152e00ec832f9d72e903_MIT2_60s20_lec5.pdf>: Heat released when fuel burns, and its heating value
<!-- END GENERATED: links -->
