---
tags: [rule, derived]
---

# Air pressure with height (constant temperature)

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
p = p_0 * exp(-M * g * h / (R * T))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p` | pressure at height h | `Pa` |
| `p_0` | pressure at the starting height | `Pa` |
| `M` | mass of one mole of air | `kg/mol` |
| `g` | strength of gravity | `m/s^2` |
| `h` | height above the starting point | `m` |
| `R` | gas constant | `J/(mol*K)` |
| `T` | constant absolute temperature | `K` |

- **Conditions:** `p_0 > 0`; `M > 0`; `g > 0`; `R > 0`; `T > 0`
- **Assumes:** still ideal gas; constant temperature, gravity and mix of gases
- **Doesn't apply to:** large height changes where temperature varies; aircraft navigation
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Air higher up has less air above it to support, so pressure falls. Air also gets less dense. Lean combines the pressure balance, `dp/dh = −ρg`, with `ρ = pM/(RT)` from the ideal gas law.

## Worked example

At 288 K, with `M = 0.029 kg/mol` and a starting pressure of 101 000 Pa, the pressure 1000 m higher is `101000 × e^(−0.029 × 9.81 × 1000 / (8.314 × 288)) ≈ 89 700 Pa`.

## When it works

Use it as an estimate over a limited height. Real air temperature changes with height. Don't use this for aircraft navigation.

## Common mistakes

- Using Celsius instead of kelvin.
- Using the molar mass in g/mol.
- Assuming density stays the same over several kilometres.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Atmosphere](../atmosphere.md)
- **Fields:** [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md), [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Related:** [Pressure with depth](../../../fluid_dynamics/pressure/hydrostatic_pressure/hydrostatic_pressure.md), [Ideal gas law](../../../thermodynamics_and_heat_transfer/gases/ideal_gas_law/ideal_gas_law.md), [Cooling of rising dry air](../dry_lapse_rate/dry_lapse_rate.md)
- **Situations:** [Rain cloud: Forming in rising air](../../../../objects/rain_cloud/situations/rain_cloud_forming.md)
- **Objects:** [Rain cloud](../../../../objects/rain_cloud/rain_cloud.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-1-fluids-density-and-pressure>: How atmospheric pressure falls exponentially at constant temperature
<!-- END GENERATED: links -->
