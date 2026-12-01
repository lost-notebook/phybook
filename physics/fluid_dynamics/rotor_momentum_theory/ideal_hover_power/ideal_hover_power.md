---
tags: [rule, derived]
---

# Ideal hover power

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P = T * sqrt(T / (2 * rho * A))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | ideal power given to the air | `W` |
| `T` | thrust | `N` |
| `rho` | air density | `kg/m^3` |
| `A` | rotor disk area | `m^2` |

- **Conditions:** `T > 0`; `rho > 0`; `A > 0`
- **Assumes:** steady hover in still air; ideal uniform airflow without swirl; constant air density; away from the ground; no energy losses
- **Doesn't apply to:** climbing; descending; forward flight; close to the ground; motor or battery power
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the lowest power an ideal rotor needs to hover in this model. For the same thrust, a larger rotor needs less power because it moves more air at a lower speed.

## Worked example

A rotor makes 11.8 N of thrust in air with a density of 1.2 kg/m³. Its disk area is 0.0707 m² (made-up values). The power is `11.8 × √(11.8 / (2 × 1.2 × 0.0707)) ≈ 98 W`.

## When it works

Use it as an ideal minimum for steady hover in still air, away from the ground. Real rotors, motors and electronics all lose energy, so the battery must supply more power than this.

## Common mistakes

- Treating this as battery power.
- Expecting doubled thrust to need only double the power. With the same rotor and air, it needs about 2.8 times as much.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotor momentum theory](../rotor_momentum_theory.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Ideal rotor power](../rotor_disk_power/rotor_disk_power.md), [Ideal hover air speed](../hover_air_speed/hover_air_speed.md)
- **Used in results:** [Drone: ideal hover power](../../../../objects/drone/results/drone_hover_power/drone_hover_power.md), [Motor with propeller: ideal hover power](../../../../objects/motor_with_propeller/results/motor_with_propeller_hover_power/motor_with_propeller_hover_power.md)
- **Related:** [Rotor figure of merit](../figure_of_merit/figure_of_merit.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Ideal power as thrust times the air speed at the disk, and that real power is usually about 15% higher
- <https://ntrs.nasa.gov/api/citations/19790009640/downloads/19790009640.pdf>: Equation 2.9 on page 38, which gives the air speed
<!-- END GENERATED: links -->
