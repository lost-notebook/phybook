---
tags: [rule, experimental]
---

# Air drag

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
F_d = C_d * rho * A_b * v**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_d` | size of the air drag | `N` |
| `C_d` | measured drag coefficient | none |
| `rho` | air density | `kg/m^3` |
| `A_b` | reference area used to measure C_d | `m^2` |
| `v` | speed relative to the air | `m/s` |

- **Conditions:** `C_d >= 0`; `rho > 0`; `A_b > 0`; `v >= 0`
- **Assumes:** C_d was measured for this shape in matching conditions
- **Doesn't apply to:** conditions where C_d wasn't measured
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Air drag resists an object's movement through the air. If `C_d` stays the same, doubling the speed gives **four times** the drag. Drag acts opposite to the object's motion **relative to the air**.

## Worked example

An object moves at 5.0 m/s through still air with a density of 1.2 kg/m³. Its reference area is 0.020 m², and `C_d = 1.0` (made-up values). The drag is `1.0 × 1.2 × 0.020 × 5.0² / 2 = 0.30 N`.

## When it works

Use a `C_d` measured for a similar shape and direction of airflow, and in similar conditions. Always use the same reference area as the test. `C_d` can change with speed, size and surface texture. At very low speeds or for tiny objects, drag may not follow a simple speed-squared pattern.

## Common mistakes

- Using speed over the ground when there's wind.
- Using a different reference area from the one used to measure `C_d`.
- Treating drag as always downward. It acts opposite to the motion relative to the air.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Drag](../drag.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md), [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md), [Ballistics](../../../../fields/field_ballistics.md)
- **Used to derive:** [Ballistic coefficient and drag](../../../classical_mechanics/ballistics/drag_deceleration/drag_deceleration.md), [Terminal speed](../terminal_speed/terminal_speed.md)
- **Describes the same effect as:** [Drag on a small, slow sphere (Stokes's law)](../stokes_law/stokes_law.md)
- **Related:** [Force needed at a steady speed](../../../classical_mechanics/vehicle_dynamics/road_load/road_load.md), [Mach number](../../compressible_flow/mach_number/mach_number.md), [Rotor airflow on the body](../airflow_on_body/airflow_on_body.md), [Induced drag coefficient](../induced_drag/induced_drag.md), [Drag on a small, slow sphere (Stokes's law)](../stokes_law/stokes_law.md), [Lift](../../lift/lift_force/lift_force.md), [Lift-to-drag ratio](../../lift/lift_to_drag_ratio/lift_to_drag_ratio.md), [Motor with propeller: climb acceleration](../../../../objects/motor_with_propeller/results/motor_with_propeller_climb_acceleration/motor_with_propeller_climb_acceleration.md), [Motor with propeller: descent acceleration](../../../../objects/motor_with_propeller/results/motor_with_propeller_descent_acceleration/motor_with_propeller_descent_acceleration.md)
- **Situations:** [Car: Driving at a steady speed](../../../../objects/car/situations/car_steady_speed.md), [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md), [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Car](../../../../objects/car/car.md), [Football](../../../../objects/football/football.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Paper plane](../../../../objects/paper_plane/paper_plane.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/drag-equation/>: The drag equation, how drag coefficients are measured and why the reference area matters
<!-- END GENERATED: links -->
