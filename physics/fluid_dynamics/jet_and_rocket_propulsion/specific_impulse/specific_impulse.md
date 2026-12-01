---
tags: [rule, definition]
---

# Specific impulse

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
I_sp = F / (m_p * g_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I_sp` | specific impulse | `s` |
| `F` | thrust | `N` |
| `m_p` | mass flow rate of propellant | `kg/s` |
| `g_0` | standard gravity, 9.80665 m/s² | `m/s^2` |

- **Conditions:** `m_p > 0`; `g_0 > 0`
- **Assumes:** steady thrust and mass flow
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Specific impulse shows how much thrust an engine gets from each kilogram of propellant used per second. A higher value means it uses propellant more efficiently.

## Worked example

A rocket makes 5000 N while using 2.0 kg/s (made-up values). Its specific impulse is `5000 / (2.0 × 9.80665) ≈ 255 s`.

## When it works

For a rocket, count all the propellant. For a jet, sources usually count only the fuel. **Always use the standard value of `g_0`**, even on the Moon, because it's only used to define the unit.

## Common mistakes

- Changing `g_0` with the local strength of gravity.
- Comparing rocket and jet values without checking what each one counts.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Jet and rocket propulsion](../jet_and_rocket_propulsion.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Related:** [General thrust equation](../general_thrust/general_thrust.md), [Ideal rocket equation](../rocket_equation/rocket_equation.md), [Thrust-specific fuel consumption](../thrust_specific_fuel/thrust_specific_fuel.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/specific-impulse/>: Specific impulse from thrust and mass flow rate
<!-- END GENERATED: links -->
