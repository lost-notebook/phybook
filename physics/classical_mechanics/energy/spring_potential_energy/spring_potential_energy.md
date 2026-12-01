---
tags: [rule, definition]
---

# Energy stored in a spring

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
U = k * x**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `U` | energy stored in the spring | `J` |
| `k` | spring constant | `N/m` |
| `x` | stretch or compression from its natural length | `m` |

- **Conditions:** `k > 0`
- **Assumes:** the spring follows Hooke's law; energy is zero at the natural length
- **Doesn't apply to:** stretching beyond the linear range
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Stretching or compressing a spring stores energy. Doubling the stretch stores **four times** as much.

## Worked example

A spring with `k = 200 N/m` is stretched by 0.050 m (made-up values). It stores `200 × 0.050² / 2 = 0.25 J`.

## When it works

Use it within the spring's linear range. Real springs lose a little energy as heat each time they stretch and spring back.

## Common mistakes

- Using the spring's total length instead of the stretch.
- Forgetting the ½.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Energy](../energy.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md), [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Used to derive:** [Energy of a mass vibrating on a spring](../../../waves_and_acoustics/vibration/vibration_energy/vibration_energy.md)
- **Related:** [Hooke's law for a spring](../../forces/spring_force/spring_force.md), [Work and potential energy](../conservative_work/conservative_work.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/8-1-potential-energy-of-a-system>: Elastic potential energy of a spring
<!-- END GENERATED: links -->
