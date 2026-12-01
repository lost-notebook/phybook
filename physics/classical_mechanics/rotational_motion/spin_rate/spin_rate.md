---
tags: [rule, definition]
---

# Angular speed from turns per second

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
omega = 2 * pi * n
```

| Symbol | Meaning | Unit |
|---|---|---|
| `omega` | angular speed | `rad/s` |
| `n` | spin speed, in turns per second | `rev/s` |

- **Assumes:** one full turn is 2π radians
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

One full turn is 2π radians. Use this to convert turns per second into radians per second. **The unit checker can't catch mistakes between them**, because neither turns nor radians have a dimension.

## Worked example

A propeller spins at 100 turns per second (made-up value). Its angular speed is `2π × 100 ≈ 628 rad/s`.

## When it works

It always works. For RPM, divide by 60 first to get turns per second.

## Common mistakes

- Using RPM for `n`.
- Using turns per second where a formula needs rad/s, or the other way round.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Used to derive:** [Propeller efficiency](../../../fluid_dynamics/propellers/propeller_efficiency/propeller_efficiency.md)
- **Used in results:** [Motor with propeller: full-power thrust](../../../../objects/motor_with_propeller/results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)
- **Related:** [Angular velocity](../angular_velocity/angular_velocity.md), [Propeller thrust](../../../fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md), [Period and angular frequency](../../oscillations/oscillation_period/oscillation_period.md), [Rotational power](../rotational_power/rotational_power.md), [Speed of a point on a spinning object](../tangential_speed/tangential_speed.md), [Motor back-EMF](../../../electromagnetism/electric_motors/motor_back_emf/motor_back_emf.md)
- **Situations:** [Motor: Running at a steady speed](../../../../objects/motor/situations/motor_running_steadily.md)
- **Objects:** [Motor](../../../../objects/motor/motor.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-1-rotational-variables>: Converting turns to radians
<!-- END GENERATED: links -->
