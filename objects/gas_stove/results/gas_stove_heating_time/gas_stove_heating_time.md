---
tags: [result, derived]
---

# Gas stove: time to heat water

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
t = m_w * c * dT / (eta_s * P_f)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `t` | heating time | `s` |
| `m_w` | mass of the water | `kg` |
| `c` | specific heat of the water | `J/(kg*K)` |
| `dT` | temperature rise | `K` |
| `eta_s` | fraction of the fuel's heat that reaches the water | none |
| `P_f` | fuel's heating power, using its heating value | `W` |

- **Conditions:** `m_w > 0`; `c > 0`; `dT >= 0`; `eta_s > 0`; `eta_s <= 1`; `P_f > 0`
- **Assumes:** constant burner power and heating efficiency; water doesn't boil; efficiency and power use the same kind of heating value
- **Doesn't apply to:** boiling water
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives how long it takes to heat the water before it boils.

## Worked example

Heating 1.0 kg of water by 80 K with a 2000 W burner, where 40% of the heat reaches the water, takes `1.0 × 4190 × 80 / (0.40 × 2000) ≈ 419 s`, or about 7 minutes (made-up values).

## When it works

Use a heating efficiency measured with a similar pan, lid, flame and temperature range. Boiling needs latent heat as well.

## Common mistakes

- Assuming all the fuel's heat reaches the water.
- Using it after the water starts to boil.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Gas stove](../../gas_stove.md)
- **Fields:** [Combustion Physics](../../../../fields/field_combustion_physics.md), [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Builds on:** [Heat needed to change temperature](../../../../physics/thermodynamics_and_heat_transfer/temperature/specific_heat/specific_heat.md)
- **Situations:** [Gas stove: Heating water](../../situations/gas_stove_heating_water.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/1-4-heat-transfer-specific-heat-and-calorimetry>: Heat needed to change temperature
<!-- END GENERATED: links -->
