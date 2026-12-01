---
tags: [rule, definition]
---

# Angular momentum

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
L = I * omega
```

| Symbol | Meaning | Unit |
|---|---|---|
| `L` | angular momentum about the axis | `kg*m^2/s` |
| `I` | moment of inertia about the same axis | `kg*m^2` |
| `omega` | angular velocity | `rad/s` |

- **Conditions:** `I > 0`
- **Assumes:** rigid object turning about a fixed axis
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Angular momentum is the rotational version of momentum. It grows with both the moment of inertia and the angular velocity.

## Worked example

A wheel with `I = 0.10 kg·m²` spins at 20 rad/s (made-up values). Its angular momentum along the axis is `0.10 × 20 = 2.0 kg·m²/s`.

## When it works

This gives angular momentum **along the axis** of a rigid object turning about a fixed axis. For some shapes or axes, angular momentum can also point in other directions.

## Common mistakes

- Using values about different axes.
- Using turns per second instead of rad/s.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Related:** [Momentum](../../momentum/linear_momentum/linear_momentum.md), [Conservation of angular momentum](../angular_momentum_conservation/angular_momentum_conservation.md)
- **Situations:** [Bicycle wheel: Rolling at a steady speed](../../../../objects/bicycle_wheel/situations/bicycle_wheel_rolling.md)
- **Objects:** [Bicycle wheel](../../../../objects/bicycle_wheel/bicycle_wheel.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/11-2-angular-momentum>: Angular momentum of a rigid object
<!-- END GENERATED: links -->
