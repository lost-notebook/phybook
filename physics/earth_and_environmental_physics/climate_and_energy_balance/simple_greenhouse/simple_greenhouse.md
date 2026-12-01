---
tags: [rule, derived]
---

# One-layer greenhouse model

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T_s = 2**(1/4) * T_e
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T_s` | surface temperature in this model | `K` |
| `T_e` | effective radiating temperature | `K` |

- **Conditions:** `T_e > 0`
- **Assumes:** one thin layer of air lets sunlight through and absorbs all heat radiation; surface and air each have one temperature and radiate ideally; all energy flows balance; air movement and evaporation carry no heat
- **Doesn't apply to:** climate forecasts
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Greenhouse gases absorb and give off heat radiation. In this simple model, the surface gets energy from both the Sun and the air. **It must be warmer** to send the same total energy back out.

The planet's energy balance gives `T_a = T_e` for the air. The surface balance is `σT_s⁴ = σT_e⁴ + σT_a⁴`. Lean starts with these equations.

## Worked example

With `T_e = 255 K`, the model gives a surface temperature of `2^(1/4) × 255 ≈ 303 K`. This is warmer than Earth's average because the real atmosphere is more complex.

## When it works

It explains the basic effect but **doesn't predict real climate change**. Real air absorbs different wavelengths by different amounts, and moving air and water also carry heat.

## Common mistakes

- Treating this as a climate forecast.
- Thinking greenhouse gases create energy. They change how it moves.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Climate and energy balance](../climate_and_energy_balance.md)
- **Fields:** [Environmental Physics](../../../../fields/field_environmental_physics.md)
- **Related:** [Simple planet temperature](../planet_temperature/planet_temperature.md), [Stefan–Boltzmann law](../../../thermodynamics_and_heat_transfer/thermal_radiation/stefan_boltzmann_law/stefan_boltzmann_law.md)

## Sources

- <https://earthobservatory.nasa.gov/features/EnergyBalance>: Energy flows and Earth's greenhouse effect
<!-- END GENERATED: links -->
