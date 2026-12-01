---
tags: [rule, definition]
---

# Period and angular frequency

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
T = 2 * pi / omega
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | time for one full cycle | `s` |
| `omega` | angular frequency | `rad/s` |

- **Conditions:** `omega > 0`
- **Assumes:** regular, repeating motion
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The period is the time for one full back-and-forth movement. Frequency in hertz is `1/T`.

## Worked example

Something oscillates at 10 rad/s (made-up value). Its period is `2π / 10 ≈ 0.63 s`.

## When it works

It works for any regular, repeating motion.

## Common mistakes

- Using frequency in hertz instead of angular frequency.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Oscillations](../oscillations.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md), [Wave Physics](../../../../fields/field_wave_physics.md)
- **Used to derive:** [Kepler's third law for a circular orbit](../../../astrophysics_and_cosmology/orbits/kepler_third_law/kepler_third_law.md), [Period of a simple pendulum (small swings)](../pendulum_period/pendulum_period.md), [Period of a mass on a spring](../spring_oscillator_period/spring_oscillator_period.md)
- **Related:** [Angular speed from turns per second](../../rotational_motion/spin_rate/spin_rate.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-1-simple-harmonic-motion>: Period, frequency and angular frequency
<!-- END GENERATED: links -->
