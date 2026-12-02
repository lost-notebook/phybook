---
tags: [rule, experimental]
---

# Ideal gas law

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
p * V = n * R * T
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p` | absolute pressure | `Pa` |
| `V` | volume | `m^3` |
| `n` | amount of gas | `mol` |
| `R` | gas constant | `J/(mol*K)` |
| `T` | absolute temperature | `K` |

- **Conditions:** `p > 0`; `V > 0`; `n > 0`; `R > 0`; `T > 0`
- **Assumes:** gas in equilibrium; molecules far enough apart to ignore their size and the forces between them
- **Doesn't apply to:** gases close to becoming liquid; very high pressures
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This links a gas's pressure, volume, amount and temperature. Heating a gas in a sealed, rigid container raises its pressure. The gas constant is `R ≈ 8.314 J/(mol·K)`.

## Worked example

1.0 mol of gas at 300 K fills 0.025 m³ (made-up values). Its pressure is `1.0 × 8.314 × 300 / 0.025 ≈ 99 800 Pa`.

## When it works

It works well for air and many other gases at everyday pressures. It's less accurate at high pressure, or when a gas is close to becoming a liquid.

## Common mistakes

- Using Celsius instead of kelvin.
- Using gauge pressure instead of **absolute** pressure.
- Using mass for `n`. Here, `n` is the number of moles.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gases](../gases.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Used to derive:** [Molecular kinetic energy and temperature](../../../statistical_mechanics/kinetic_theory/molecular_energy/molecular_energy.md), [Ideal gas with no heat transfer](../adiabatic_process/adiabatic_process.md), [Extra internal energy in compressed gas](../compressed_gas_energy/compressed_gas_energy.md), [Work by a gas at constant temperature](../isothermal_work/isothermal_work.md), [Speed of sound in a gas](../../../waves_and_acoustics/sound/gas_sound_speed/gas_sound_speed.md)
- **Related:** [Celsius to kelvin](../../temperature/celsius_to_kelvin/celsius_to_kelvin.md), [Osmotic pressure of a dilute solution](../../../condensed_matter/soft_matter/osmotic_pressure/osmotic_pressure.md), [Air pressure with height (constant temperature)](../../../earth_and_environmental_physics/atmosphere/barometric_formula/barometric_formula.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/2-1-molecular-model-of-an-ideal-gas>: The ideal gas law, and when real gases follow it
<!-- END GENERATED: links -->
