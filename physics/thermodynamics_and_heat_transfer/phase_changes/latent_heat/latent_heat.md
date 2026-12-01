---
tags: [rule, experimental]
---

# Latent heat

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
Q = m * L
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | size of the heat added or released | `J` |
| `m` | mass that changes state | `kg` |
| `L` | measured latent heat | `J/kg` |

- **Conditions:** `m >= 0`; `L > 0`
- **Assumes:** a pure material changing state at constant pressure; L matches this change, temperature and pressure
- **Doesn't apply to:** warming or cooling without a change of state
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Melting and boiling take heat, even though a pure material's temperature stays the same at constant pressure. Freezing and condensing give off the same amount of heat.

## Worked example

Melting 0.10 kg of ice at 0 °C, with `L ≈ 334 000 J/kg`, takes `0.10 × 334 000 ≈ 33 400 J` (made-up mass).

## When it works

Use the value for the right change, because boiling and melting need different amounts. Mixtures often change state over a range of temperatures.

## Common mistakes

- Using the mass of the whole sample when only part of it changes state.
- Adding a temperature change during melting or boiling at constant pressure.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Phase changes](../phase_changes.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md), [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Related:** [Heat needed to change temperature](../../temperature/specific_heat/specific_heat.md), [Vapour pressure and temperature (Clausius–Clapeyron)](../../../earth_and_environmental_physics/weather/clausius_clapeyron/clausius_clapeyron.md), [Heat from burning fuel](../../combustion/combustion_heat/combustion_heat.md)
- **Situations:** [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md), [Rain cloud: Forming in rising air](../../../../objects/rain_cloud/situations/rain_cloud_forming.md), [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Gas stove](../../../../objects/gas_stove/gas_stove.md), [Rain cloud](../../../../objects/rain_cloud/rain_cloud.md), [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/1-5-phase-changes>: Latent heat for melting and boiling
<!-- END GENERATED: links -->
