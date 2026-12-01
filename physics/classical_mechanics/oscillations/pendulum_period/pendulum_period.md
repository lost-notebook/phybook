---
tags: [rule, derived]
---

# Period of a simple pendulum (small swings)

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T = 2 * pi * sqrt(L / g)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | period | `s` |
| `L` | distance from the pivot to the mass | `m` |
| `g` | strength of gravity | `m/s^2` |

- **Conditions:** `L > 0`; `g > 0`
- **Assumes:** small swings, using sin θ ≈ θ; small mass on a light rod or string that doesn't stretch; no damping
- **Doesn't apply to:** large swings; large or uneven hanging objects
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

For small swings, a pendulum's period depends only on its length and gravity. **Its mass doesn't matter.**

For small angles, `sin θ ≈ θ`, so the motion is close to simple harmonic motion, where `ω² = g/L`. Lean starts with that **simplified** equation. It doesn't prove how close the approximation is.

## Worked example

A 2.0 m pendulum, where `g = 9.81 m/s²`, has a period of `2π × √(2.0 / 9.81) ≈ 2.8 s` (made-up values).

## When it works

It's very close for small swings. At 20° from vertical, the true period is a bit less than 1% longer, and the difference grows for larger swings. A large or uneven object needs the formula for a physical pendulum.

## Common mistakes

- Using it for large swings without allowing for the error.
- Measuring only the string, instead of from the pivot to the centre of the mass.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Oscillations](../oscillations.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Builds on:** [Simple harmonic motion](../simple_harmonic_motion/simple_harmonic_motion.md), [Period and angular frequency](../oscillation_period/oscillation_period.md)
- **Situations:** [Playground swing: Swinging freely](../../../../objects/playground_swing/situations/playground_swing_swinging.md)
- **Objects:** [Playground swing](../../../../objects/playground_swing/playground_swing.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-4-pendulums>: Period of a simple pendulum and the small-angle approximation
<!-- END GENERATED: links -->
