---
tags: [rule, derived]
---

# Ideal rocket equation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
dv = v_eq * log(m_0 / m_1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dv` | ideal increase in speed | `m/s` |
| `v_eq` | thrust divided by propellant flow rate (effective exhaust speed) | `m/s` |
| `m_0` | starting mass | `kg` |
| `m_1` | final mass, with the rocket and remaining propellant | `kg` |

- **Conditions:** `v_eq > 0`; `m_0 >= m_1`; `m_1 > 0`
- **Assumes:** constant effective exhaust speed; thrust points along the motion; no gravity, drag or other outside forces
- **Doesn't apply to:** launch planning; rockets that need gravity or drag included
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A rocket speeds up by sending mass out behind it. Its gain in speed depends on exhaust speed and **how much of its mass is propellant**. Here, `log` means the natural logarithm (ln). Lean uses `m dv/dt = −v_eq dm/dt` and calculus.

## Worked example

With an effective exhaust speed of 2500 m/s and a mass that falls from 1000 kg to 400 kg, the ideal gain is `2500 × ln(1000 / 400) ≈ 2290 m/s` (made-up values).

## When it works

Gravity, air drag and turning make the real gain smaller. For a rocket with several stages, find the gain for each stage and add them. This isn't a launch calculator.

## Common mistakes

- Using base-10 logarithms.
- Forgetting to include the empty rocket and payload in `m_1`.
- Thinking a rocket pushes against the ground or air.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Jet and rocket propulsion](../jet_and_rocket_propulsion.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md), [Ballistics](../../../../fields/field_ballistics.md)
- **Related:** [General thrust equation](../general_thrust/general_thrust.md), [Specific impulse](../specific_impulse/specific_impulse.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/ideal-rocket-equation/>: The ideal rocket equation and how it is worked out
<!-- END GENERATED: links -->
