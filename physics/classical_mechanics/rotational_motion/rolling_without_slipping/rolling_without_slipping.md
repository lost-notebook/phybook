---
tags: [rule, definition]
---

# Rolling without slipping

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
v = R * omega
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | speed of the wheel's centre | `m/s` |
| `R` | wheel radius | `m` |
| `omega` | angular speed | `rad/s` |

- **Conditions:** `R > 0`
- **Assumes:** round, rigid wheel; the wheel doesn't slip; flat surface that isn't moving
- **Doesn't apply to:** slipping or skidding wheels
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When a wheel rolls without slipping, the point touching the ground isn't sliding. Each full turn moves the wheel forward by one circumference.

## Worked example

A wheel with a radius of 0.35 m turns at 20 rad/s (made-up values). Its centre moves at `0.35 × 20 = 7.0 m/s`.

## When it works

Use it when there is no slipping. A tyre that is braking, accelerating or turning can slip a little, so its actual speed can differ from this.

## Common mistakes

- Using it for a skidding or spinning wheel.
- Using kinetic friction. The contact point isn't sliding, so any friction is static.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md), [Tribology](../../../../fields/field_tribology.md)
- **Used to derive:** [Driving force from engine torque](../../vehicle_dynamics/wheel_drive_force/wheel_drive_force.md)
- **Used in results:** [Bicycle wheel: total rolling energy](../../../../objects/bicycle_wheel/results/bicycle_wheel_rolling_energy/bicycle_wheel_rolling_energy.md)
- **Related:** [Speed of a point on a spinning object](../tangential_speed/tangential_speed.md), [Maximum static friction](../../friction/static_friction_limit/static_friction_limit.md), [Rolling resistance](../../friction/rolling_resistance/rolling_resistance.md), [Tyre slip while braking](../../vehicle_dynamics/tyre_slip/tyre_slip.md)
- **Situations:** [Bicycle wheel: Rolling at a steady speed](../../../../objects/bicycle_wheel/situations/bicycle_wheel_rolling.md)
- **Objects:** [Bicycle wheel](../../../../objects/bicycle_wheel/bicycle_wheel.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/11-1-rolling-motion>: Rolling without slipping, and speed from radius and angular speed
<!-- END GENERATED: links -->
