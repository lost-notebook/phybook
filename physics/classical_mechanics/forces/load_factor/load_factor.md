---
tags: [rule, definition]
---

# Load factor (g-force)

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
n_z = F_up / W
```

| Symbol | Meaning | Unit |
|---|---|---|
| `n_z` | vertical load factor, in multiples of g | none |
| `F_up` | total upward force, not counting gravity | `N` |
| `W` | size of the weight | `N` |

- **Conditions:** `W > 0`
- **Assumes:** forces along the vertical direction, with up as positive
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Load factor compares the upward force that supports an object with its weight. It describes how heavy the object **feels**, and is often called g-force. It isn't gravity.

NASA defines it for aircraft as lift divided by weight. Here, the same ratio is used with all the vertical forces except gravity. For an aircraft in level flight, that's its lift.

## Worked example

A unit weighs 10 N, and the other vertical forces on it add up to 15 N upward (made-up values). Its load factor is `15 / 10 = 1.5`, so it feels 1.5 times as heavy as usual.

## When it works

Use it for forces in the vertical direction. Add thrust, ground support and lift, then subtract air drag if it acts downward. It is 1 in steady hover and 0 in free fall without air drag.

## Common mistakes

- Including weight in `F_up`.
- Thinking a load factor of 0 means there's no gravity.
- Adding load factor as another force.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Forces](../forces.md)
- **Also in:** [Fluid dynamics](../../../fluid_dynamics/fluid_dynamics.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Related:** [Weight](../weight/weight.md), [Push from the ground on a moving body](../../../biophysics/body_mechanics/ground_reaction_force/ground_reaction_force.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../../../objects/ball/situations/ball_thrown.md), [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md), [Playground swing: Swinging freely](../../../../objects/playground_swing/situations/playground_swing_swinging.md), [Satellite: In a circular orbit](../../../../objects/satellite/situations/satellite_orbiting.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md), [Drone with four propellers](../../../../objects/drone/drone.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Playground swing](../../../../objects/playground_swing/playground_swing.md), [Satellite](../../../../objects/satellite/satellite.md)

## Sources

- <https://www.nasa.gov/wp-content/uploads/2014/10/563411main_ftnl_student_manual.pdf>: Load factor as lift divided by weight, given in multiples of g
<!-- END GENERATED: links -->
