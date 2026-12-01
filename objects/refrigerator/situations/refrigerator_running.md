---
tags: [situation]
---

# Refrigerator: Running steadily

<!-- BEGIN GENERATED: links -->
**Object:** [Refrigerator](../refrigerator.md)

**Conditions:** complete cycles; steady cold-space and room temperatures; door closed

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| heat taken from the cold space | from the cold space into the refrigerant | [Refrigerator performance (COP)](../../../physics/thermodynamics_and_heat_transfer/heat_engines/refrigerator_performance/refrigerator_performance.md) | – |
| work put in | into the refrigerant | [Refrigerator performance (COP)](../../../physics/thermodynamics_and_heat_transfer/heat_engines/refrigerator_performance/refrigerator_performance.md) | – |
| heat released to the room | from the refrigerant into the room | [Refrigerator energy balance](../../../physics/thermodynamics_and_heat_transfer/heat_engines/refrigerator_balance/refrigerator_balance.md) | – |
| heat leaking in through the walls | from the room into the cold space | [Thermal resistances in series](../../../physics/thermodynamics_and_heat_transfer/conduction/series_thermal_resistance/series_thermal_resistance.md) | – |

**Other rules:** [First law of thermodynamics](../../../physics/thermodynamics_and_heat_transfer/laws_of_thermodynamics/first_law_thermodynamics/first_law_thermodynamics.md), [Second law of thermodynamics](../../../physics/thermodynamics_and_heat_transfer/laws_of_thermodynamics/second_law_thermodynamics/second_law_thermodynamics.md), [Carnot limit for a refrigerator](../../../physics/thermodynamics_and_heat_transfer/heat_engines/refrigerator_limit/refrigerator_limit.md), [Entropy change at constant temperature](../../../physics/thermodynamics_and_heat_transfer/entropy/entropy_change/entropy_change.md), [Celsius to kelvin](../../../physics/thermodynamics_and_heat_transfer/temperature/celsius_to_kelvin/celsius_to_kelvin.md), [Latent heat](../../../physics/thermodynamics_and_heat_transfer/phase_changes/latent_heat/latent_heat.md), [Heat needed to change temperature](../../../physics/thermodynamics_and_heat_transfer/temperature/specific_heat/specific_heat.md), [Thermal resistance](../../../physics/thermodynamics_and_heat_transfer/conduction/thermal_resistance/thermal_resistance.md), [Fourier's law for a flat wall](../../../physics/thermodynamics_and_heat_transfer/conduction/fourier_conduction/fourier_conduction.md), [Convection (Newton's law of cooling)](../../../physics/thermodynamics_and_heat_transfer/convection/newton_convection/newton_convection.md)

**Results:** [Refrigerator: heat released to the room](../results/refrigerator_heat_to_room/refrigerator_heat_to_room.md)

**Missing rules:** how the refrigerant changes through each part of the cycle
<!-- END GENERATED: links -->

The refrigerator uses work to move heat from cold to warm. To keep its temperature steady, the cold space must lose as much heat through the refrigerator as it gains from leaks, food and anything else inside it. **The heat leaking in is part of that balance.** It isn't extra heat released to the room on top of `Q_h`.

The refrigerator releases more heat than it takes from the cold space, because it also releases the energy from the work. So leaving its door open **warms** a closed room overall.

To find the leak, use the thermal resistance from the room's air to the air inside, including the insulation and the air next to each surface. Door seals and shelves can let in extra heat.
