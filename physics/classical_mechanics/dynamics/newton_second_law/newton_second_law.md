---
tags: [rule, law]
---

# Newton's second law

<!-- BEGIN GENERATED: facts -->
**Law**

```text
F_net = m * a
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_net` | net outside force along one direction | `N` |
| `m` | mass | `kg` |
| `a` | acceleration along the same direction | `m/s^2` |

- **Conditions:** `m > 0`
- **Assumes:** constant mass; non-accelerating reference frame; speeds much lower than the speed of light
- **Doesn't apply to:** changing mass; speeds close to the speed of light
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The net force on an object sets its acceleration. A larger net force gives a larger acceleration, and a larger mass gives a smaller one. Use the formula separately for each direction.

## Worked example

A net force of 6 N acts on a 2 kg box (made-up values). Its acceleration is `a = 6 / 2 = 3 m/s²`, in the direction of the net force.

## When it works

It works for everyday objects with constant mass. Add up **every** outside force first, using one sign convention. Don't use this form for a rocket that is losing mass, or at speeds close to the speed of light.

## Common mistakes

- Using one force instead of the net force.
- Including forces that parts of the object exert on each other.
- Mixing up mass (kg) and weight (N).

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Dynamics](../dynamics.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md)
- **Used to derive:** [Push from the ground on a moving body](../../../biophysics/body_mechanics/ground_reaction_force/ground_reaction_force.md), [Ballistic coefficient and drag](../../ballistics/drag_deceleration/drag_deceleration.md), [Centripetal force](../centripetal_force/centripetal_force.md), [Work–energy theorem](../../energy/work_energy_theorem/work_energy_theorem.md), [Ground support](../../forces/ground_support/ground_support.md), [Normal force on a slope](../../forces/slope_normal_force/slope_normal_force.md), [Angle where sliding starts](../../friction/sliding_angle/sliding_angle.md), [Impulse–momentum theorem](../../momentum/impulse_momentum_theorem/impulse_momentum_theorem.md), [Period of a mass on a spring](../../oscillations/spring_oscillator_period/spring_oscillator_period.md), [Balanced forces](../../statics/force_equilibrium/force_equilibrium.md), [Braking distance](../../vehicle_dynamics/braking_distance/braking_distance.md), [Rollover limit on a flat turn](../../vehicle_dynamics/rollover_limit/rollover_limit.md), [Weight transfer while braking](../../vehicle_dynamics/weight_transfer/weight_transfer.md), [Terminal speed](../../../fluid_dynamics/drag/terminal_speed/terminal_speed.md), [Steady glide](../../../fluid_dynamics/lift/glide_ratio/glide_ratio.md), [Stall speed in level flight](../../../fluid_dynamics/lift/stall_speed/stall_speed.md), [Pressure with depth](../../../fluid_dynamics/pressure/hydrostatic_pressure/hydrostatic_pressure.md), [Electron plasma frequency](../../../plasma_physics/plasma_waves/plasma_frequency/plasma_frequency.md)
- **Used in results:** [Box on a ramp: acceleration while sliding down](../../../../objects/box_on_ramp/results/box_on_ramp_sliding_acceleration/box_on_ramp_sliding_acceleration.md), [Motor with propeller: climb acceleration](../../../../objects/motor_with_propeller/results/motor_with_propeller_climb_acceleration/motor_with_propeller_climb_acceleration.md), [Motor with propeller: descent acceleration](../../../../objects/motor_with_propeller/results/motor_with_propeller_descent_acceleration/motor_with_propeller_descent_acceleration.md), [Motor with propeller: hover condition](../../../../objects/motor_with_propeller/results/motor_with_propeller_hover_condition/motor_with_propeller_hover_condition.md)
- **Related:** [Newton's first law](../newton_first_law/newton_first_law.md), [Newton's third law](../newton_third_law/newton_third_law.md), [Newton's law from a Lagrangian](../../lagrangian_and_hamiltonian_mechanics/lagrangian_particle/lagrangian_particle.md), [Newton's second law for rotation](../../rotational_motion/rotational_second_law/rotational_second_law.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../../../objects/ball/situations/ball_thrown.md), [Bicycle wheel: Rolling at a steady speed](../../../../objects/bicycle_wheel/situations/bicycle_wheel_rolling.md), [Box on a ramp: At rest](../../../../objects/box_on_ramp/situations/box_on_ramp_at_rest.md), [Box on a ramp: Sliding down](../../../../objects/box_on_ramp/situations/box_on_ramp_sliding_down.md), [Car: Braking](../../../../objects/car/situations/car_braking.md), [Car: Steady cornering](../../../../objects/car/situations/car_cornering.md), [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md), [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md), [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md), [Playground swing: Swinging freely](../../../../objects/playground_swing/situations/playground_swing_swinging.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md), [Bicycle wheel](../../../../objects/bicycle_wheel/bicycle_wheel.md), [Box on a ramp](../../../../objects/box_on_ramp/box_on_ramp.md), [Car](../../../../objects/car/car.md), [Drone with four propellers](../../../../objects/drone/drone.md), [Football](../../../../objects/football/football.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Paper plane](../../../../objects/paper_plane/paper_plane.md), [Playground swing](../../../../objects/playground_swing/playground_swing.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-3-newtons-second-law>: The vector and one-direction forms, constant mass, and using only outside forces
<!-- END GENERATED: links -->
