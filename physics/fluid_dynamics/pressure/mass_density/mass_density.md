---
tags: [rule, definition]
---

# Density

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
rho = m / V
```

| Symbol | Meaning | Unit |
|---|---|---|
| `rho` | density | `kg/m^3` |
| `m` | mass | `kg` |
| `V` | volume | `m^3` |

- **Conditions:** `m > 0`; `V > 0`
- **Assumes:** the same density throughout, or an average over the volume
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Density is how much mass fits into each cubic metre.

## Worked example

2.0 kg of a liquid fills 0.0020 m³ (made-up values). Its density is `2.0 / 0.0020 = 1000 kg/m³`.

## When it works

Use it for a uniform material, or to find an average. A gas's density changes a lot with pressure and temperature.

## Common mistakes

- Mixing up litres and cubic metres. One cubic metre is 1000 litres.
- Using sea-level air density at high altitude.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Pressure](../pressure.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Used to derive:** [Density of a cubic crystal](../../../condensed_matter/crystals/cubic_crystal_density/cubic_crystal_density.md), [Bernoulli's equation](../../fluid_flow/bernoulli_equation/bernoulli_equation.md), [Pressure with depth](../hydrostatic_pressure/hydrostatic_pressure.md), [Speed of sound in a gas](../../../waves_and_acoustics/sound/gas_sound_speed/gas_sound_speed.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-1-fluids-density-and-pressure>: Density as mass divided by volume
<!-- END GENERATED: links -->
