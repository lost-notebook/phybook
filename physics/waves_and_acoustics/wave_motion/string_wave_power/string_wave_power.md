---
tags: [rule, derived]
---

# Power of a wave on a string

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P = mu * omega**2 * A**2 * v / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | average power | `W` |
| `mu` | mass of each metre of string | `kg/m` |
| `omega` | angular frequency | `rad/s` |
| `A` | amplitude | `m` |
| `v` | wave speed | `m/s` |

- **Conditions:** `mu > 0`; `v > 0`; `A >= 0`
- **Assumes:** sine wave travelling on an ideal string; average over whole cycles
- **Doesn't apply to:** standing waves
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A wave carries energy without moving the string along with it. Its power grows with the **square** of both amplitude and frequency. Each metre holds an average of `μω²A²/2` of energy. Lean starts with this and multiplies it by the wave speed.

## Worked example

With `μ = 0.0050 kg/m`, `ω = 100 rad/s`, `A = 0.010 m` and `v = 100 m/s`, the power is `0.0050 × 100² × 0.010² × 100 / 2 = 0.25 W` (made-up values).

## When it works

Use it for a travelling wave. An ideal standing wave carries no power along the string on average.

## Common mistakes

- Using the distance from the top to the bottom of the wave as its amplitude. Use half of it.
- Using it for a standing wave.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Wave motion](../wave_motion.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md)
- **Related:** [Wave speed on a string](../string_wave_speed/string_wave_speed.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/16-4-energy-and-power-of-a-wave>: Average power of a sine wave on a string
<!-- END GENERATED: links -->
