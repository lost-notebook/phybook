---
tags: [rule, law]
---

# Newton's second law for rotation

<!-- BEGIN GENERATED: facts -->
**Law**

```text
tau_net = I * alpha
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau_net` | net outside torque about the axis | `N*m` |
| `I` | moment of inertia about the same axis | `kg*m^2` |
| `alpha` | angular acceleration | `rad/s^2` |

- **Conditions:** `I > 0`
- **Assumes:** rigid body turning about a fixed axis; constant moment of inertia
- **Doesn't apply to:** changing shape; an axis that changes direction
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Net torque changes how fast an object spins, just as net force changes how fast it moves. Moment of inertia measures how hard that change is. It depends on both the mass and how far it is from the axis.

## Worked example

A net torque of 0.010 N·m acts on a rotor with `I = 0.0020 kg·m²` (made-up values). Its angular acceleration is `0.010 / 0.0020 = 5.0 rad/s²`.

## When it works

It works for rigid objects turning about a fixed axis. Measure every torque and the moment of inertia about **that same axis**, and use one sign convention. At a steady spin, the net torque is zero.

## Common mistakes

- Using degrees or turns per second squared instead of radians per second squared.
- Using a moment of inertia for a different axis.
- Leaving out drag or friction torque.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Used to derive:** [Balanced torques](../../statics/torque_equilibrium/torque_equilibrium.md)
- **Used in results:** [Motor with propeller: guide torque](../../../../objects/motor_with_propeller/results/motor_with_propeller_guide_torque/motor_with_propeller_guide_torque.md)
- **Related:** [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md), [Torque](../torque/torque.md), [Propeller torque](../../../fluid_dynamics/propellers/propeller_torque/propeller_torque.md)
- **Situations:** [Brake pad and disc: Braking](../../../../objects/disc_brake/situations/disc_brake_braking.md), [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md), [Motor with propeller: On the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_on_ground.md), [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md), [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md), [Motor with propeller: Climbing](../../../../objects/motor_with_propeller/situations/motor_with_propeller_climbing.md), [Motor with propeller: Descending](../../../../objects/motor_with_propeller/situations/motor_with_propeller_descending.md), [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Brake pad and disc](../../../../objects/disc_brake/disc_brake.md), [Motor](../../../../objects/motor/motor.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Propeller](../../../../objects/propeller/propeller.md), [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-7-newtons-second-law-for-rotation>: The law for a rigid body turning about a fixed axis
<!-- END GENERATED: links -->
