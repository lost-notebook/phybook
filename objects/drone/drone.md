---
tags: [object]
---

# Drone with four propellers

<!-- BEGIN GENERATED: facts -->
**Directions and signs:** Up is positive. Anticlockwise torque, seen from above, is positive.

| Property | Meaning | Unit |
|---|---|---|
| `W` | total weight, including the battery and load | `N` |
| `A` | disk area of one propeller | `m^2` |
<!-- END GENERATED: facts -->

A simple drone with four matching motors and propellers, its centre of mass in the middle and its propellers level. **It reuses the motor-with-propeller entry**, but without the guide that stops its body spinning.

Two propellers spin clockwise and two spin anticlockwise, so the torques on the drone's body can balance.

This page covers only an ideal hover. It doesn't cover the flight controller, how the drone tilts or moves, or how its propellers affect each other. **It can't tell you whether a real drone is safe to fly.**

<!-- BEGIN GENERATED: links -->
## Connections

- **Parts:** [Motor with propeller](../motor_with_propeller/motor_with_propeller.md)
- **Fields:** [Propulsion Physics](../../fields/field_propulsion_physics.md), [Dynamics](../../fields/field_dynamics.md), [Aerodynamics](../../fields/field_aerodynamics.md), [Rotational Dynamics](../../fields/field_rotational_dynamics.md)

### Missing rules

- flight controller and sensors
- tilting and moving sideways
- how propellers affect each other
- turning left or right
- battery flight time
<!-- END GENERATED: links -->
