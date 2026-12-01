---
tags: [rule, definition]
---

# Mass flow rate

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
m_dot = rho * A * v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `m_dot` | mass passing each second | `kg/s` |
| `rho` | fluid density | `kg/m^3` |
| `A` | area the fluid passes through | `m^2` |
| `v` | fluid speed straight through the area | `m/s` |

- **Conditions:** `rho > 0`; `A > 0`; `v >= 0`
- **Assumes:** same density and speed across the whole area; flow straight through the area
- **Doesn't apply to:** uneven flow, unless you use average values that give the right total
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Mass flow rate tells you how many kilograms of fluid pass through an area each second. Denser fluid, a larger area or faster flow all increase it.

## Worked example

Air with a density of 1.2 kg/m³ passes through an area of 0.0707 m² at 8.33 m/s (made-up values). The mass flow rate is `1.2 × 0.0707 × 8.33 ≈ 0.707 kg/s`.

## When it works

Use it when the density and speed are the same across the area, and the fluid flows straight through it. If they vary, add up the flow through each small part of the area. If the flow is at an angle, use only the part of its speed that points straight through.

## Common mistakes

- Mixing up mass flow rate (kg/s) and volume flow rate (m³/s).
- Using the far wake speed with the propeller's area.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fluid flow](../fluid_flow.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md), [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Used to derive:** [Power carried by wind](../../../earth_and_environmental_physics/renewable_energy/wind_power/wind_power.md), [Continuity equation](../continuity_equation/continuity_equation.md), [Ideal hover thrust](../../rotor_momentum_theory/hover_thrust/hover_thrust.md)
- **Related:** [Volume flow rate](../volume_flow_rate/volume_flow_rate.md), [General thrust equation](../../jet_and_rocket_propulsion/general_thrust/general_thrust.md), [Rotor momentum balance](../../rotor_momentum_theory/rotor_momentum_balance/rotor_momentum_balance.md)
- **Situations:** [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/mass-flow-rate/>: Mass flow rate from density, area and speed
- <https://openstax.org/books/university-physics-volume-1/pages/14-5-fluid-dynamics>: Mass flow rate as the mass passing a point over time
<!-- END GENERATED: links -->
