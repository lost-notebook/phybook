---
tags: [rule, experimental]
---

# Rotor airflow on the body

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
F_b = C_b * rho * A_s * v_b**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_b` | downward force on the body | `N` |
| `C_b` | measured vertical drag coefficient of the body | none |
| `rho` | air density | `kg/m^3` |
| `A_s` | body area in the airflow, seen from above | `m^2` |
| `v_b` | speed of the rotor's airflow at the body | `m/s` |

- **Conditions:** `C_b >= 0`; `rho > 0`; `A_s >= 0`; `v_b >= 0`
- **Assumes:** steady hover away from the ground; same airflow speed and drag coefficient over the whole area
- **Doesn't apply to:** close to the ground, unless tested; climbing or descending, unless tested
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Air pushed down by a rotor can hit the body, motor or load below it. This pushes that part **down**, so the rotor needs extra thrust to hover. It's often called download.

NASA's method divides the body into parts and adds up the force on each one. This formula is for one part with uniform airflow.

## Worked example

Air with a density of 1.2 kg/m³ hits a 0.010 m² part of the body at 10 m/s, and `C_b = 1.0` (made-up values). The downward force is `1.0 × 1.2 × 0.010 × 10² / 2 = 0.60 N`.

## When it works

Use it for a body below a rotor hovering away from the ground. Use the airflow speed **at the body**, ideally from a test. If the speed or `C_b` varies, divide the body into parts and add up their forces. Near the ground, the download is usually smaller and needs its own data.

## Common mistakes

- Adding this when the measured thrust already includes it.
- Using the far wake speed without checking the actual speed at the body.
- Counting body area that isn't in the airflow.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Drag](../drag.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md), [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Related:** [Air drag](../air_drag/air_drag.md), [Ideal hover air speed](../../rotor_momentum_theory/hover_air_speed/hover_air_speed.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19790009640/downloads/19790009640.pdf>: Pages 37–38: equation 2.7 for the downward force on part of a body. This formula is for a part with uniform airflow
<!-- END GENERATED: links -->
