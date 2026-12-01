---
tags: [rule, derived]
---

# Power carried by wind

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P_w = rho * A * v**3 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P_w` | power carried through the area | `W` |
| `rho` | air density | `kg/m^3` |
| `A` | area at right angles to the wind | `m^2` |
| `v` | wind speed | `m/s` |

- **Conditions:** `rho > 0`; `A > 0`; `v >= 0`
- **Assumes:** uniform wind straight through the area; kinetic energy only
- **Doesn't apply to:** a turbine's electrical output
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The power carried by wind grows with the **cube of its speed**. Doubling wind speed gives eight times the power. Each second, the moving air carries `ṁv²/2` of kinetic energy.

## Worked example

Wind at 8.0 m/s passes through a 100 m² area, with an air density of 1.2 kg/m³. Its power is `1.2 × 100 × 8.0³ / 2 ≈ 30 700 W` (made-up values).

## When it works

A turbine can't take all this power, because the air must keep moving. Average the **cube of the speeds**, not just the speeds. Using the average speed alone usually gives too little.

## Common mistakes

- Treating this as a turbine's electrical output.
- Cubing the average speed instead of averaging the cubes.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Renewable energy](../renewable_energy.md)
- **Fields:** [Environmental Physics](../../../../fields/field_environmental_physics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Builds on:** [Mass flow rate](../../../fluid_dynamics/fluid_flow/mass_flow_rate/mass_flow_rate.md), [Kinetic energy](../../../classical_mechanics/energy/kinetic_energy/kinetic_energy.md)
- **Used to derive:** [Betz limit](../betz_limit/betz_limit.md)
- **Used in results:** [Wind turbine: ideal power limit](../../../../objects/wind_turbine/results/wind_turbine_power_limit/wind_turbine_power_limit.md)
- **Situations:** [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/mass-flow-rate/>: Mass flow rate
- <https://openstax.org/books/university-physics-volume-1/pages/7-2-kinetic-energy>: Kinetic energy
<!-- END GENERATED: links -->
