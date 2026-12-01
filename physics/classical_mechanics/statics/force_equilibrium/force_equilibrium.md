---
tags: [rule, derived]
---

# Balanced forces

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
sum of all outside forces along a direction = 0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_j` | outside force j along the direction, with its sign | `N` |

- **Assumes:** at rest, or moving without acceleration; non-accelerating reference frame; constant mass
- **Doesn't apply to:** accelerating objects
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If an object's centre of mass isn't accelerating, the outside forces on it balance in every direction.

## Worked example

Two ropes each pull up on a still 20 N sign with 10 N (made-up values). The forces add up to `10 + 10 − 20 = 0 N`.

## When it works

Check each direction separately. Balanced forces alone don't stop an object from turning, so check torques too.

## Common mistakes

- Forgetting a force, such as the push from a wall.
- Assuming balanced forces also mean balanced torques.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Statics](../statics.md)
- **Fields:** [Statics](../../../../fields/field_statics.md)
- **Builds on:** [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md)
- **Used to derive:** [Tension in a blood vessel wall (Laplace)](../../../biophysics/blood_flow/vessel_wall_tension/vessel_wall_tension.md), [Ideal pulley system](../ideal_pulley/ideal_pulley.md), [Two equal bars holding a load](../truss_joint/truss_joint.md), [Banked turn without friction](../../vehicle_dynamics/banked_turn/banked_turn.md), [Force needed at a steady speed](../../vehicle_dynamics/road_load/road_load.md), [Rollover limit on a flat turn](../../vehicle_dynamics/rollover_limit/rollover_limit.md), [Weight transfer while braking](../../vehicle_dynamics/weight_transfer/weight_transfer.md)
- **Used in results:** [Drone: thrust from each propeller](../../../../objects/drone/results/drone_rotor_thrust/drone_rotor_thrust.md), [Human arm: downward force at the elbow](../../../../objects/human_arm/results/human_arm_elbow_force/human_arm_elbow_force.md), [Ladder: friction needed](../../../../objects/ladder/results/ladder_friction/ladder_friction.md)
- **Related:** [Balanced torques](../torque_equilibrium/torque_equilibrium.md)
- **Situations:** [Box on a ramp: At rest](../../../../objects/box_on_ramp/situations/box_on_ramp_at_rest.md), [Car: Driving at a steady speed](../../../../objects/car/situations/car_steady_speed.md), [Car: Braking](../../../../objects/car/situations/car_braking.md), [Car: Steady cornering](../../../../objects/car/situations/car_cornering.md), [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Human arm holding a weight: Holding a weight still](../../../../objects/human_arm/situations/human_arm_holding.md), [Ladder against a wall: At rest](../../../../objects/ladder/situations/ladder_at_rest.md), [Loaded shelf: Carrying an even load](../../../../objects/loaded_shelf/situations/loaded_shelf_even_load.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Box on a ramp](../../../../objects/box_on_ramp/box_on_ramp.md), [Car](../../../../objects/car/car.md), [Drone with four propellers](../../../../objects/drone/drone.md), [Human arm holding a weight](../../../../objects/human_arm/human_arm.md), [Ladder against a wall](../../../../objects/ladder/ladder.md), [Loaded shelf](../../../../objects/loaded_shelf/loaded_shelf.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-1-conditions-for-static-equilibrium>: Balancing forces and torques
<!-- END GENERATED: links -->
