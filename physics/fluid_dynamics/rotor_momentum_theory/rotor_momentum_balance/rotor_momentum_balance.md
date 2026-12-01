---
tags: [rule, law]
---

# Rotor momentum balance

<!-- BEGIN GENERATED: facts -->
**Law**

```text
T = m_dot * w
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | thrust | `N` |
| `m_dot` | mass of air passing through the rotor each second | `kg/s` |
| `w` | air speed far below the rotor | `m/s` |

- **Conditions:** `T > 0`; `m_dot > 0`; `w > 0`
- **Assumes:** steady hover in still air; ideal uniform airflow without swirl; constant air density; away from the ground
- **Doesn't apply to:** climbing; descending; forward flight; close to the ground
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A rotor creates thrust by pushing air downward. In hover, the air starts almost still and reaches speed `w` far below the rotor. The thrust equals the downward momentum given to the air each second.

This is a starting point for the ideal rotor model. The source gives the form that also covers forward motion. In hover, the starting air speed is zero.

## Worked example

A rotor moves 0.707 kg of air each second, and the air reaches 16.7 m/s far below it (made-up values). The thrust is `0.707 × 16.7 ≈ 11.8 N`.

## When it works

Use it for an ideal rotor hovering steadily, away from the ground. If the air is already moving as it reaches the rotor, use the **change** in speed instead.

## Common mistakes

- Adding this thrust to thrust from another formula. Both describe the same force.
- Using the speed at the rotor instead of the speed far below it.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotor momentum theory](../rotor_momentum_theory.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Used to derive:** [Far wake speed in hover](../far_wake_speed/far_wake_speed.md), [Ideal hover thrust](../hover_thrust/hover_thrust.md)
- **Related:** [Mass flow rate](../../fluid_flow/mass_flow_rate/mass_flow_rate.md), [Newton's third law](../../../classical_mechanics/dynamics/newton_third_law/newton_third_law.md), [General thrust equation](../../jet_and_rocket_propulsion/general_thrust/general_thrust.md), [Rotor energy balance](../rotor_energy_balance/rotor_energy_balance.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Thrust from the change in air momentum. In hover, the incoming air starts at rest
<!-- END GENERATED: links -->
