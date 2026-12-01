---
tags: [rule, derived]
---

# Ideal hover air speed

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_i = sqrt(T / (2 * rho * A))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_i` | air speed through the rotor disk | `m/s` |
| `T` | thrust | `N` |
| `rho` | air density | `kg/m^3` |
| `A` | rotor disk area | `m^2` |

- **Conditions:** `T > 0`; `rho > 0`; `A > 0`; `v_i >= 0`
- **Assumes:** steady hover in still air; ideal uniform airflow without swirl; constant air density; away from the ground; no energy losses
- **Doesn't apply to:** climbing; descending; forward flight; close to the ground
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the speed of the air passing through an ideal rotor as it hovers. More thrust means faster air, while a larger rotor or denser air means slower air.

## Worked example

A rotor makes 11.8 N of thrust in air with a density of 1.2 kg/m³. Its disk area is 0.0707 m² (made-up values). The air speed is `√(11.8 / (2 × 1.2 × 0.0707)) ≈ 8.3 m/s`.

## When it works

Use it for an ideal rotor hovering steadily in still air, away from the ground. Real airflow isn't the same across the whole rotor, so treat the result as an ideal average.

## Common mistakes

- Leaving out the 2.
- Using this as the rotor's spin speed or blade speed.
- Using it while climbing, descending or close to the ground.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotor momentum theory](../rotor_momentum_theory.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Ideal hover thrust](../hover_thrust/hover_thrust.md)
- **Used to derive:** [Ideal hover power](../ideal_hover_power/ideal_hover_power.md)
- **Related:** [Rotor airflow on the body](../../drag/airflow_on_body/airflow_on_body.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19790009640/downloads/19790009640.pdf>: Equation 2.9 on page 38, rearranged to find the air speed
- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: The ideal rotor model and its assumptions
<!-- END GENERATED: links -->
