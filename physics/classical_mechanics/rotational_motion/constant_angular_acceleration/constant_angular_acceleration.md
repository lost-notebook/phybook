---
tags: [rule, derived]
---

# Spin with constant angular acceleration

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
omega = omega_0 + alpha * t
theta = theta_0 + omega_0 * t + alpha * t**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `omega` | angular velocity at time t | `rad/s` |
| `omega_0` | angular velocity at time zero | `rad/s` |
| `alpha` | constant angular acceleration | `rad/s^2` |
| `t` | time since the start | `s` |
| `theta` | angle at time t | `rad` |
| `theta_0` | angle at time zero | `rad` |

- **Assumes:** turning about a fixed axis; constant angular acceleration
- **Doesn't apply to:** changing angular acceleration
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

These formulas match the ones for constant acceleration along a line, with angles in place of positions. Lean proves them **by reusing those two proofs**.

## Worked example

A wheel starts from rest with an angular acceleration of 2.0 rad/s². After 3.0 s, it spins at 6.0 rad/s and has turned through `2.0 × 3.0² / 2 = 9.0 rad` (made-up values).

## When it works

Use them only while angular acceleration stays constant. Motor torque and air resistance often change with speed, so this may be true only for a short time.

## Common mistakes

- Using degrees.
- Using them when the torque is changing.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Kinematics](../../../../fields/field_kinematics.md)
- **Builds on:** [Angular velocity](../angular_velocity/angular_velocity.md), [Angular acceleration](../angular_acceleration/angular_acceleration.md), [Velocity with constant acceleration](../../motion/constant_acceleration_velocity/constant_acceleration_velocity.md), [Position with constant acceleration](../../motion/constant_acceleration_position/constant_acceleration_position.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-2-rotation-with-constant-angular-acceleration>: Formulas for constant angular acceleration
<!-- END GENERATED: links -->
