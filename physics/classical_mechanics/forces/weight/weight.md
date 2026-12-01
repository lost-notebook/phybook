---
tags: [rule, definition]
---

# Weight

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
W = m * g
```

| Symbol | Meaning | Unit |
|---|---|---|
| `W` | size of the weight | `N` |
| `m` | mass | `kg` |
| `g` | strength of gravity where the object is | `m/s^2` |

- **Conditions:** `m > 0`; `g > 0`
- **Assumes:** uniform gravity across the object
- **Doesn't apply to:** large changes in height if g is kept constant
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Weight is the pull of gravity on an object. It acts downward **all the time**, whether the object is on the ground, hovering or falling.

## Worked example

A 1.2 kg unit (made-up value), where `g = 9.81 m/s²`, weighs `W = 1.2 × 9.81 ≈ 11.8 N`.

## When it works

It works well near the Earth's surface, or anywhere else if you use the local value of `g`. Over large changes in height, `g` changes too.

## Common mistakes

- Giving weight in kilograms. Kilograms measure mass.
- Thinking weight disappears in the air or in free fall.
- Mixing up weight and g-force. See the load factor rule.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Forces](../forces.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md)
- **Used to derive:** [Push from the ground on a moving body](../../../biophysics/body_mechanics/ground_reaction_force/ground_reaction_force.md), [Simple walking speed limit](../../../biophysics/body_mechanics/walking_speed_limit/walking_speed_limit.md), [Strength of gravity from a sphere](../../gravity/surface_gravity/surface_gravity.md), [Centre of gravity](../../statics/center_of_gravity/center_of_gravity.md), [Banked turn without friction](../../vehicle_dynamics/banked_turn/banked_turn.md), [Braking distance](../../vehicle_dynamics/braking_distance/braking_distance.md), [Flat-road cornering limit](../../vehicle_dynamics/cornering_limit/cornering_limit.md), [Rollover limit on a flat turn](../../vehicle_dynamics/rollover_limit/rollover_limit.md), [Pressure with depth](../../../fluid_dynamics/pressure/hydrostatic_pressure/hydrostatic_pressure.md)
- **Used in results:** [Box on a ramp: acceleration while sliding down](../../../../objects/box_on_ramp/results/box_on_ramp_sliding_acceleration/box_on_ramp_sliding_acceleration.md), [Motor with propeller: maximum extra mass](../../../../objects/motor_with_propeller/results/motor_with_propeller_maximum_extra_mass/motor_with_propeller_maximum_extra_mass.md)
- **Related:** [Gravitational energy near the Earth's surface](../../energy/gravitational_potential_energy/gravitational_potential_energy.md), [Ground support](../ground_support/ground_support.md), [Load factor (g-force)](../load_factor/load_factor.md), [Weight on a slope](../weight_on_slope/weight_on_slope.md), [Drone: thrust from each propeller](../../../../objects/drone/results/drone_rotor_thrust/drone_rotor_thrust.md), [Motor with propeller: climb acceleration](../../../../objects/motor_with_propeller/results/motor_with_propeller_climb_acceleration/motor_with_propeller_climb_acceleration.md), [Motor with propeller: descent acceleration](../../../../objects/motor_with_propeller/results/motor_with_propeller_descent_acceleration/motor_with_propeller_descent_acceleration.md), [Motor with propeller: hover condition](../../../../objects/motor_with_propeller/results/motor_with_propeller_hover_condition/motor_with_propeller_hover_condition.md), [Motor with propeller: ideal hover power](../../../../objects/motor_with_propeller/results/motor_with_propeller_hover_power/motor_with_propeller_hover_power.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../../../objects/ball/situations/ball_thrown.md), [Ball: Bouncing on a floor, with air drag ignored](../../../../objects/ball/situations/ball_bouncing.md), [Bicycle wheel: Rolling at a steady speed](../../../../objects/bicycle_wheel/situations/bicycle_wheel_rolling.md), [Box on a ramp: At rest](../../../../objects/box_on_ramp/situations/box_on_ramp_at_rest.md), [Box on a ramp: Sliding down](../../../../objects/box_on_ramp/situations/box_on_ramp_sliding_down.md), [Car: Driving at a steady speed](../../../../objects/car/situations/car_steady_speed.md), [Car: Braking](../../../../objects/car/situations/car_braking.md), [Car: Steady cornering](../../../../objects/car/situations/car_cornering.md), [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md), [Human arm holding a weight: Holding a weight still](../../../../objects/human_arm/situations/human_arm_holding.md), [Ladder against a wall: At rest](../../../../objects/ladder/situations/ladder_at_rest.md), [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md), [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md), [Playground swing: Swinging freely](../../../../objects/playground_swing/situations/playground_swing_swinging.md), [Rain cloud: Forming in rising air](../../../../objects/rain_cloud/situations/rain_cloud_forming.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md), [Bicycle wheel](../../../../objects/bicycle_wheel/bicycle_wheel.md), [Box on a ramp](../../../../objects/box_on_ramp/box_on_ramp.md), [Car](../../../../objects/car/car.md), [Drone with four propellers](../../../../objects/drone/drone.md), [Football](../../../../objects/football/football.md), [Human arm holding a weight](../../../../objects/human_arm/human_arm.md), [Ladder against a wall](../../../../objects/ladder/ladder.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Paper plane](../../../../objects/paper_plane/paper_plane.md), [Playground swing](../../../../objects/playground_swing/playground_swing.md), [Rain cloud](../../../../objects/rain_cloud/rain_cloud.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-4-mass-and-weight>: Weight as mass times the acceleration due to gravity
<!-- END GENERATED: links -->
