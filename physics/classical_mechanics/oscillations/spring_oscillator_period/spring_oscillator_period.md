---
tags: [rule, derived]
---

# Period of a mass on a spring

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T = 2 * pi * sqrt(m / k)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | period | `s` |
| `m` | mass | `kg` |
| `k` | spring constant | `N/m` |

- **Conditions:** `m > 0`; `k > 0`
- **Assumes:** ideal spring with mass small enough to ignore; no damping; motion along the spring; moves in simple harmonic motion
- **Doesn't apply to:** significant damping; heavy springs
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A heavier mass makes the cycle longer, and a stiffer spring makes it shorter. **The size of the movement doesn't matter** within the spring's linear range.

## Worked example

A 0.50 kg mass is on a spring with `k = 200 N/m` (made-up values). Its period is `2π × √(0.50 / 200) ≈ 0.31 s`.

## When it works

It also works for a vertical spring if you measure from where the mass hangs at rest. If the spring's mass matters, the period is longer.

## Common mistakes

- Thinking a bigger movement takes longer.
- Swapping `m` and `k`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Oscillations](../oscillations.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Builds on:** [Simple harmonic motion](../simple_harmonic_motion/simple_harmonic_motion.md), [Hooke's law for a spring](../../forces/spring_force/spring_force.md), [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md), [Period and angular frequency](../oscillation_period/oscillation_period.md)
- **Related:** [Damped oscillation](../damped_frequency/damped_frequency.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-1-simple-harmonic-motion>: Period of a mass on a spring
<!-- END GENERATED: links -->
