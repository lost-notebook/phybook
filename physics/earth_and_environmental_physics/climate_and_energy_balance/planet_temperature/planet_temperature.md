---
tags: [rule, derived]
---

# Simple planet temperature

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T_e = (S_0 * (1 - a) / (4 * sigma))**(1/4)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T_e` | effective radiating temperature | `K` |
| `S_0` | sunlight intensity at the planet's distance | `W/m^2` |
| `a` | fraction of sunlight reflected (albedo) | none |
| `sigma` | Stefan–Boltzmann constant | `W/(m^2*K^4)` |

- **Conditions:** `S_0 > 0`; `a >= 0`; `a < 1`; `sigma > 0`
- **Assumes:** average over the whole planet; incoming and outgoing energy balance; radiates like an ideal surface at one temperature; other heat sources can be ignored
- **Doesn't apply to:** ground temperature; detailed climate predictions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A planet absorbs sunlight over a circular area, `πR²`, but gives off heat over its whole surface, `4πR²`. This explains the 4. The result is the temperature of an ideal surface that gives off the same heat, **not necessarily the temperature at the ground**.

## Worked example

For Earth, with `S_0 ≈ 1361 W/m²` and `a ≈ 0.30`, this gives `(1361 × 0.70 / (4 × 5.67 × 10⁻⁸))^(1/4) ≈ 255 K`, or about −18 °C. Earth's average ground temperature is warmer because of greenhouse gases.

## When it works

Use it for a simple long-term average. Clouds, air and oceans make the real climate much more complex. If a planet is gaining or losing heat overall, its energy isn't balanced.

## Common mistakes

- Treating this as the ground temperature.
- Forgetting the factor of 4.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Climate and energy balance](../climate_and_energy_balance.md)
- **Also in:** [Astrophysics and cosmology](../../../astrophysics_and_cosmology/astrophysics_and_cosmology.md)
- **Fields:** [Environmental Physics](../../../../fields/field_environmental_physics.md), [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Builds on:** [Stefan–Boltzmann law](../../../thermodynamics_and_heat_transfer/thermal_radiation/stefan_boltzmann_law/stefan_boltzmann_law.md)
- **Related:** [Simple star luminosity](../../../astrophysics_and_cosmology/stars/star_luminosity/star_luminosity.md), [One-layer greenhouse model](../simple_greenhouse/simple_greenhouse.md)

## Sources

- <https://earthobservatory.nasa.gov/features/EnergyBalance>: Earth's energy balance, sunlight and outgoing heat
<!-- END GENERATED: links -->
