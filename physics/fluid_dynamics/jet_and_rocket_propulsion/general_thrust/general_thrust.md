---
tags: [rule, law]
---

# General thrust equation

<!-- BEGIN GENERATED: facts -->
**Law**

```text
F = m_e * v_e - m_i * v_0 + (p_e - p_0) * A_e
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | thrust | `N` |
| `m_e` | mass flow rate out | `kg/s` |
| `v_e` | average exhaust speed relative to the engine | `m/s` |
| `m_i` | mass flow rate of air in | `kg/s` |
| `v_0` | speed of the incoming air relative to the engine | `m/s` |
| `p_e` | average pressure at the exit | `Pa` |
| `p_0` | outside pressure | `Pa` |
| `A_e` | exit area | `m^2` |

- **Conditions:** `m_e >= 0`; `m_i >= 0`; `A_e >= 0`
- **Assumes:** steady flow straight through the engine; average values across the inlet and exit; forces on the outside of the engine are handled separately
- **Doesn't apply to:** unsteady flow
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Thrust comes from speeding up material as it passes through an engine. If exhaust pressure is different from outside pressure, that adds or removes thrust. **A rocket doesn't need outside air**, so its incoming mass flow rate is zero.

## Worked example

A rocket sends out 2.0 kg/s at 2500 m/s, and its exit pressure matches the outside pressure (made-up values). Its thrust is `2.0 × 2500 = 5000 N`.

## When it works

For a jet, the outgoing flow includes the fuel. Use speeds relative to the **engine**. Drag on the outside of the engine is separate.

## Common mistakes

- Using exhaust speed relative to the ground.
- Giving a rocket incoming air.
- Leaving out the pressure part when the pressures differ.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Jet and rocket propulsion](../jet_and_rocket_propulsion.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Used to derive:** [Propulsive efficiency](../propulsive_efficiency/propulsive_efficiency.md)
- **Related:** [Rotor momentum balance](../../rotor_momentum_theory/rotor_momentum_balance/rotor_momentum_balance.md), [Mass flow rate](../../fluid_flow/mass_flow_rate/mass_flow_rate.md), [Ideal rocket equation](../rocket_equation/rocket_equation.md), [Specific impulse](../specific_impulse/specific_impulse.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/rocket-thrust-equation/>: Rocket thrust from momentum and pressure
- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/thrust-force/>: Thrust from mass flow, exit speed, flight speed and pressure
<!-- END GENERATED: links -->
