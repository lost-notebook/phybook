---
tags: [rule, derived]
---

# Ideal hover thrust

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T = 2 * rho * A * v_i**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | thrust | `N` |
| `rho` | air density | `kg/m^3` |
| `A` | rotor disk area | `m^2` |
| `v_i` | air speed through the rotor disk | `m/s` |

- **Conditions:** `rho > 0`; `A > 0`; `v_i > 0`
- **Assumes:** steady hover in still air; ideal uniform airflow without swirl; constant air density; away from the ground; no energy losses
- **Doesn't apply to:** climbing; descending; forward flight; close to the ground
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This links the thrust of an ideal hovering rotor to the speed of the air passing through it. A larger rotor can make the same thrust with slower air.

## Worked example

Air with a density of 1.2 kg/m³ passes through a 0.0707 m² rotor at 8.33 m/s (made-up values). The thrust is `2 × 1.2 × 0.0707 × 8.33² ≈ 11.8 N`.

## When it works

Use it for an ideal rotor hovering steadily in still air, away from the ground. Use the full disk area, not just the area of the blades.

## Common mistakes

- Adding this to thrust from the propeller thrust formula. They describe the **same force**.
- Using the far wake speed instead of the speed through the rotor.
- Using blade area instead of disk area.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotor momentum theory](../rotor_momentum_theory.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Mass flow rate](../../fluid_flow/mass_flow_rate/mass_flow_rate.md), [Rotor momentum balance](../rotor_momentum_balance/rotor_momentum_balance.md), [Far wake speed in hover](../far_wake_speed/far_wake_speed.md)
- **Used to derive:** [Ideal hover air speed](../hover_air_speed/hover_air_speed.md)
- **Describes the same effect as:** [Propeller thrust](../../propellers/propeller_thrust/propeller_thrust.md)
- **Related:** [Rotor ground effect (Cheeseman–Bennett)](../../propellers/ground_effect/ground_effect.md), [Propeller disk area](../../propellers/propeller_disk_area/propeller_disk_area.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19790009640/downloads/19790009640.pdf>: Equation 2.9 on page 38: hover thrust from momentum theory
- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: The ideal rotor model and its assumptions
<!-- END GENERATED: links -->
