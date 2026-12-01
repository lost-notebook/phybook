---
tags: [rule, derived]
---

# Cooling of rising dry air

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Gam = g / c_p
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Gam` | temperature drop for each metre the air rises | `K/m` |
| `g` | strength of gravity | `m/s^2` |
| `c_p` | specific heat of air at constant pressure | `J/(kg*K)` |

- **Conditions:** `g > 0`; `c_p > 0`
- **Assumes:** rising air doesn't mix or exchange heat; no water vapour condenses; its pressure matches the air around it; surrounding air has balanced pressure and almost the same density
- **Doesn't apply to:** air inside clouds; the temperature of still air
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Rising air expands as pressure falls, doing work and cooling down. Lean combines `c_p dT = dp/ρ` for each kilogram of air with the pressure balance `dp/dz = −ρg`. This is how **moving air cools**, not how still air's temperature always changes with height.

## Worked example

With `g = 9.81 m/s²` and `c_p = 1005 J/(kg·K)`, rising dry air cools by `9.81 / 1005 ≈ 0.0098 K/m`, or about 9.8 K for every kilometre.

## When it works

Use it while the air stays unsaturated. In a cloud, condensing water releases heat, so rising air cools more slowly. Phybook doesn't have a rule for that yet.

## Common mistakes

- Treating this as the actual temperature change in every part of the atmosphere.
- Using it inside a cloud.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Atmosphere](../atmosphere.md)
- **Fields:** [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Used in results:** [Rain cloud: height of the cloud base](../../../../objects/rain_cloud/results/rain_cloud_base_height/rain_cloud_base_height.md)
- **Related:** [Ideal gas with no heat transfer](../../../thermodynamics_and_heat_transfer/gases/adiabatic_process/adiabatic_process.md), [First law of thermodynamics](../../../thermodynamics_and_heat_transfer/laws_of_thermodynamics/first_law_thermodynamics/first_law_thermodynamics.md), [Air pressure with height (constant temperature)](../barometric_formula/barometric_formula.md), [Cooling rate of rising saturated air](../moist_lapse_rate/moist_lapse_rate.md), [Potential temperature](../potential_temperature/potential_temperature.md)
- **Situations:** [Rain cloud: Forming in rising air](../../../../objects/rain_cloud/situations/rain_cloud_forming.md)
- **Objects:** [Rain cloud](../../../../objects/rain_cloud/rain_cloud.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/3-6-adiabatic-processes-for-an-ideal-gas>: Cooling when a gas expands without heat transfer
- <https://openstax.org/books/university-physics-volume-1/pages/14-1-fluids-density-and-pressure>: Pressure balance in a still fluid
<!-- END GENERATED: links -->
