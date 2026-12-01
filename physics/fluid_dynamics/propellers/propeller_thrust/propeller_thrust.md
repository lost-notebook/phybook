---
tags: [rule, experimental]
---

# Propeller thrust

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
T = C_T * rho * n**2 * D**4
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | thrust | `N` |
| `C_T` | measured thrust coefficient | none |
| `rho` | air density | `kg/m^3` |
| `n` | spin speed, in turns per second | `rev/s` |
| `D` | propeller diameter | `m` |

- **Conditions:** `rho > 0`; `n >= 0`; `D > 0`
- **Assumes:** C_T was measured for this propeller in matching conditions
- **Doesn't apply to:** conditions where C_T wasn't measured
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives a propeller's thrust from its size and spin speed, the air density and a measured number, `C_T`. If `C_T` stays the same, doubling the spin speed gives **four times** the thrust.

`C_T` depends on the blade shape and on how fast the propeller moves through the air compared with how fast it spins. It can also change with propeller size and blade-tip speed.

## Worked example

A 0.30 m propeller spins at 100 turns per second in air with a density of 1.2 kg/m³, and `C_T = 0.10` (made-up values). Its thrust is `0.10 × 1.2 × 100² × 0.30⁴ ≈ 9.7 N`.

## When it works

Use a `C_T` measured for the same propeller in similar conditions. Hover data may not work while climbing or descending. Check whether the test setup already included ground effect or airflow on the body.

## Common mistakes

- Using RPM or rad/s for `n`. This formula needs **turns per second**, which is RPM divided by 60.
- Using a `C_T` from a source that defines it differently.
- Adding this to ideal hover thrust. They describe the **same force**.
- Adding effects that were already included when `C_T` was measured.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Propellers](../propellers.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Used to derive:** [Propeller efficiency](../propeller_efficiency/propeller_efficiency.md)
- **Used in results:** [Motor with propeller: full-power thrust](../../../../objects/motor_with_propeller/results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)
- **Describes the same effect as:** [Ideal hover thrust](../../rotor_momentum_theory/hover_thrust/hover_thrust.md)
- **Related:** [Propeller disk area](../propeller_disk_area/propeller_disk_area.md), [Angular speed from turns per second](../../../classical_mechanics/rotational_motion/spin_rate/spin_rate.md), [Propeller advance ratio](../advance_ratio/advance_ratio.md), [Rotor ground effect (Cheeseman–Bennett)](../ground_effect/ground_effect.md), [Propeller torque](../propeller_torque/propeller_torque.md), [Drone: thrust from each propeller](../../../../objects/drone/results/drone_rotor_thrust/drone_rotor_thrust.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Propeller](../../../../objects/propeller/propeller.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Section 11.7.4: propeller thrust from a thrust coefficient, air density, spin speed and diameter
<!-- END GENERATED: links -->
