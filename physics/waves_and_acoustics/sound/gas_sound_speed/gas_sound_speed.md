---
tags: [rule, derived]
---

# Speed of sound in a gas

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
c = sqrt(gamma * R * T / M)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `c` | speed of sound | `m/s` |
| `gamma` | ratio of specific heats | none |
| `R` | gas constant | `J/(mol*K)` |
| `T` | absolute temperature | `K` |
| `M` | mass of one mole | `kg/mol` |

- **Conditions:** `gamma > 1`; `R > 0`; `T > 0`; `M > 0`
- **Assumes:** ideal gas; small sound waves with no heat transfer
- **Doesn't apply to:** strong shock waves; gases close to becoming liquid
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Sound travels faster in warmer gases and in gases with lighter molecules. At a fixed temperature, **pressure has no effect** on sound in an ideal gas. Lean starts with `c² = γp/ρ` and uses the ideal gas law to replace pressure and density.

## Worked example

Air has `γ = 1.4` and `M = 0.029 kg/mol`. At 293 K, the speed of sound is `√(1.4 × 8.314 × 293 / 0.029) ≈ 343 m/s`.

## When it works

Use it for gases that are close to ideal. Humidity slightly changes the speed in air. Strong shock waves travel faster than this.

## Common mistakes

- Using Celsius instead of kelvin.
- Using the molar mass in g/mol.
- Thinking lower air pressure alone slows sound at the same temperature.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Sound](../sound.md)
- **Also in:** [Thermodynamics and heat transfer](../../../thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md), [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md)
- **Builds on:** [Ideal gas law](../../../thermodynamics_and_heat_transfer/gases/ideal_gas_law/ideal_gas_law.md), [Density](../../../fluid_dynamics/pressure/mass_density/mass_density.md)
- **Related:** [Mach number](../../../fluid_dynamics/compressible_flow/mach_number/mach_number.md)
- **Situations:** [Bursting balloon: Bursting](../../../../objects/bursting_balloon/situations/bursting_balloon_bursting.md), [Loudspeaker: Playing in an open space](../../../../objects/loudspeaker/situations/loudspeaker_open_space.md)
- **Objects:** [Bursting balloon](../../../../objects/bursting_balloon/bursting_balloon.md), [Loudspeaker](../../../../objects/loudspeaker/loudspeaker.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/17-2-speed-of-sound>: Speed of sound in an ideal gas
<!-- END GENERATED: links -->
