---
tags: [rule, derived]
---

# Simple harmonic motion

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
a(t) = -omega**2 * x(t)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a` | acceleration | `m/s^2` |
| `omega` | angular frequency | `rad/s` |
| `x` | position measured from the balance point | `m` |

- **Conditions:** `omega > 0`
- **Assumes:** position follows x = A cos(ωt + φ); no damping
- **Doesn't apply to:** damped motion
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In simple harmonic motion, acceleration always points back toward the balance point. It gets larger as the object moves farther away. Lean takes the derivative of `x = A cos(ωt + φ)` twice.

## Worked example

At 0.10 m from the balance point, with `ω = 10 rad/s`, the size of the acceleration is `10² × 0.10 = 10 m/s²`. It points back toward the balance point (made-up values).

## When it works

Use it when the restoring force is proportional to the distance from the balance point and there's no damping.

## Common mistakes

- Thinking acceleration is zero at the farthest point. It's largest there.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Oscillations](../oscillations.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Builds on:** [Instantaneous velocity](../../motion/instantaneous_velocity/instantaneous_velocity.md), [Instantaneous acceleration](../../motion/instantaneous_acceleration/instantaneous_acceleration.md)
- **Used to derive:** [Period of a simple pendulum (small swings)](../pendulum_period/pendulum_period.md), [Period of a mass on a spring](../spring_oscillator_period/spring_oscillator_period.md), [Electron plasma frequency](../../../plasma_physics/plasma_waves/plasma_frequency/plasma_frequency.md)
- **Related:** [Two equal masses joined by springs](../coupled_oscillators/coupled_oscillators.md), [Quantum harmonic oscillator](../../../quantum_mechanics/quantum_systems/quantum_oscillator/quantum_oscillator.md), [Energy of a mass vibrating on a spring](../../../waves_and_acoustics/vibration/vibration_energy/vibration_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-1-simple-harmonic-motion>: Position and acceleration in simple harmonic motion
<!-- END GENERATED: links -->
