---
tags: [rule, experimental]
---

# Heat needed to change temperature

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
Q = m * c * dT
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | heat added | `J` |
| `m` | mass | `kg` |
| `c` | measured specific heat | `J/(kg*K)` |
| `dT` | change in temperature | `K` |

- **Conditions:** `m > 0`; `c > 0`
- **Assumes:** no change of state, such as melting; c stays almost constant over this temperature range; c matches how the material is heated
- **Doesn't apply to:** melting, freezing, boiling or condensing
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Specific heat tells you how much heat is needed to warm 1 kg of a material by 1 K. Water's is high, so it takes a lot of heat to warm up. A negative result means the material gives off heat.

## Worked example

Heating 0.25 kg of water by 60 K, with `c ≈ 4190 J/(kg·K)`, takes `0.25 × 4190 × 60 ≈ 63 000 J` (made-up mass and temperature change).

## When it works

Use it when the material doesn't melt, freeze, boil or condense. Gases need the right value for constant pressure or constant volume.

## Common mistakes

- Using it while ice melts or water boils.
- Using a gas's constant-volume value for heating at constant pressure.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Temperature](../temperature.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md), [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Used to derive:** [Simple ideal flame temperature](../../combustion/simple_flame_temperature/simple_flame_temperature.md)
- **Used in results:** [Gas stove: time to heat water](../../../../objects/gas_stove/results/gas_stove_heating_time/gas_stove_heating_time.md)
- **Related:** [Cooling over time](../../convection/newton_cooling/newton_cooling.md), [Latent heat](../../phase_changes/latent_heat/latent_heat.md)
- **Situations:** [Cup of tea: Cooling in a covered cup](../../../../objects/cup_of_tea/situations/cup_of_tea_cooling.md), [Brake pad and disc: Braking](../../../../objects/disc_brake/situations/disc_brake_braking.md), [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md), [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Cup of tea](../../../../objects/cup_of_tea/cup_of_tea.md), [Brake pad and disc](../../../../objects/disc_brake/disc_brake.md), [Gas stove](../../../../objects/gas_stove/gas_stove.md), [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/1-4-heat-transfer-specific-heat-and-calorimetry>: Heat from mass, specific heat and temperature change
<!-- END GENERATED: links -->
