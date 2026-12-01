---
tags: [rule, derived]
---

# Rotational kinetic energy

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
K = I * omega**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `K` | rotational kinetic energy | `J` |
| `I` | moment of inertia about the axis | `kg*m^2` |
| `omega` | angular speed | `rad/s` |

- **Conditions:** `I > 0`
- **Assumes:** rigid object turning about a fixed axis
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the energy an object has because it's spinning. Lean proves it for any number of particles by adding up each one's kinetic energy.

## Worked example

A rotor with `I = 0.0020 kg·m²` spins at 100 rad/s (made-up values). Its rotational energy is `0.0020 × 100² / 2 = 10 J`.

## When it works

Use it for a rigid object turning about a fixed axis. For a rolling object, add the kinetic energy from its movement along the ground.

## Common mistakes

- Using turns per second or RPM instead of rad/s.
- Counting the same kinetic energy twice for a rolling object.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Kinetic energy](../../energy/kinetic_energy/kinetic_energy.md), [Speed of a point on a spinning object](../tangential_speed/tangential_speed.md), [Moment of inertia](../moment_of_inertia/moment_of_inertia.md)
- **Used in results:** [Bicycle wheel: total rolling energy](../../../../objects/bicycle_wheel/results/bicycle_wheel_rolling_energy/bicycle_wheel_rolling_energy.md)
- **Related:** [Conservation of angular momentum](../angular_momentum_conservation/angular_momentum_conservation.md)
- **Situations:** [Bicycle wheel: Rolling at a steady speed](../../../../objects/bicycle_wheel/situations/bicycle_wheel_rolling.md)
- **Objects:** [Bicycle wheel](../../../../objects/bicycle_wheel/bicycle_wheel.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-4-moment-of-inertia-and-rotational-kinetic-energy>: Rotational kinetic energy
<!-- END GENERATED: links -->
