---
tags: [rule, derived]
---

# Pressure and temperature at a phase change

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
dp_dT = L_m / (T * dV_m)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dp_dT` | slope of the boundary on a pressure–temperature graph | `Pa/K` |
| `L_m` | heat absorbed by one mole when it changes state | `J/mol` |
| `T` | absolute temperature | `K` |
| `dV_m` | increase in volume for one mole | `m^3/mol` |

- **Conditions:** `T > 0`; `dV_m != 0`
- **Assumes:** two states are in equilibrium; latent heat and volume change are for the same direction and aren't zero
- **Doesn't apply to:** critical points
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This shows how pressure affects the temperature where a material changes state. Along the boundary, both states have the **same change in molar Gibbs energy**: `−S₁dT + V₁dp = −S₂dT + V₂dp`. Lean combines this with `L_m = T(S₂ − S₁)`.

## Worked example

Ice melts when its latent heat is about 6010 J/mol, at 273 K. Its volume falls by about `1.6 × 10⁻⁶ m³/mol`, so the slope is about −1.4 × 10⁷ Pa/K. More pressure slightly lowers ice's melting point.

## When it works

Use matching signs for latent heat and volume change. It doesn't work at a critical point, where both go to zero.

## Common mistakes

- Using the wrong sign for the volume change.
- Using Celsius instead of kelvin.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Phase transitions](../phase_transitions.md)
- **Also in:** [Thermodynamics and heat transfer](../../../thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Related:** [Vapour pressure and temperature (Clausius–Clapeyron)](../../../earth_and_environmental_physics/weather/clausius_clapeyron/clausius_clapeyron.md), [Entropy change at constant temperature](../../../thermodynamics_and_heat_transfer/entropy/entropy_change/entropy_change.md)

## Sources

- <https://ocw.mit.edu/courses/5-60-thermodynamics-kinetics-spring-2008/b0a92c89aebdb34b4a6eee3829f8621d_5_60_lecture18.pdf>: The slope of a phase boundary
<!-- END GENERATED: links -->
