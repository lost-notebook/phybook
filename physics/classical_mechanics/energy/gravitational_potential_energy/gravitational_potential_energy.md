---
tags: [rule, definition]
---

# Gravitational energy near the Earth's surface

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
U = m * g * h
```

| Symbol | Meaning | Unit |
|---|---|---|
| `U` | gravitational potential energy | `J` |
| `m` | mass | `kg` |
| `g` | strength of gravity | `m/s^2` |
| `h` | height above a chosen zero level | `m` |

- **Conditions:** `m > 0`; `g > 0`
- **Assumes:** g stays almost the same over the change in height
- **Doesn't apply to:** large changes in height, such as in spaceflight
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Gravitational potential energy is stored when something is lifted. You choose where height is zero, and only **changes** in this energy matter.

## Worked example

A 2.0 kg ball is 5.0 m above the floor, where `g = 9.81 m/s²` (made-up values). Compared with the floor, its potential energy is `2.0 × 9.81 × 5.0 ≈ 98 J`.

## When it works

Use it for changes in height that are small compared with the Earth's radius. For spacecraft, use a formula that includes the change in gravity.

## Common mistakes

- Changing the zero level halfway through a calculation.
- Thinking negative potential energy is impossible. It just means below the zero level.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Energy](../energy.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Used to derive:** [Bernoulli's equation](../../../fluid_dynamics/fluid_flow/bernoulli_equation/bernoulli_equation.md)
- **Used in results:** [Swing: speed at the lowest point](../../../../objects/playground_swing/results/playground_swing_speed/playground_swing_speed.md)
- **Related:** [Weight](../../forces/weight/weight.md), [Work and potential energy](../conservative_work/conservative_work.md), [Gravitational energy of two objects](../../gravity/gravitational_potential_energy_general/gravitational_potential_energy_general.md)
- **Situations:** [Ball: Bouncing on a floor, with air drag ignored](../../../../objects/ball/situations/ball_bouncing.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md), [Playground swing](../../../../objects/playground_swing/playground_swing.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/8-1-potential-energy-of-a-system>: Gravitational potential energy near the Earth's surface
<!-- END GENERATED: links -->
