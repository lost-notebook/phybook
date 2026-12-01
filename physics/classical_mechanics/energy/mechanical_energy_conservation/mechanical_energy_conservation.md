---
tags: [rule, derived]
---

# Conservation of mechanical energy

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
K_i + U_i = K_f + U_f
```

| Symbol | Meaning | Unit |
|---|---|---|
| `K_i` | starting kinetic energy | `J` |
| `U_i` | starting potential energy | `J` |
| `K_f` | final kinetic energy | `J` |
| `U_f` | final potential energy | `J` |

- **Assumes:** only conservative forces do work; the work–energy theorem applies
- **Doesn't apply to:** friction, air drag or a motor doing work
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When only conservative forces do work, kinetic and potential energy can change into each other, but their **total stays the same**.

## Worked example

A 2.0 kg ball starts at rest with 98 J of potential energy. When it has fallen to the zero level without air drag, it has 98 J of kinetic energy. Its speed is `√(2 × 98 / 2.0) ≈ 9.9 m/s` (made-up values).

## When it works

Use it when friction, air drag, motors and other non-conservative forces do no work overall. If they do, add their work to the energy balance. **Total** energy is still conserved, but it can become heat or other forms of energy.

## Common mistakes

- Using it when friction or air drag matters.
- Saying energy is destroyed by friction. It mostly becomes heat.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Energy](../energy.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Work–energy theorem](../work_energy_theorem/work_energy_theorem.md), [Work and potential energy](../conservative_work/conservative_work.md)
- **Used to derive:** [Escape speed](../../../astrophysics_and_cosmology/orbits/escape_speed/escape_speed.md)
- **Used in results:** [Swing: speed at the lowest point](../../../../objects/playground_swing/results/playground_swing_speed/playground_swing_speed.md)
- **Situations:** [Ball: Bouncing on a floor, with air drag ignored](../../../../objects/ball/situations/ball_bouncing.md), [Playground swing: Swinging freely](../../../../objects/playground_swing/situations/playground_swing_swinging.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md), [Playground swing](../../../../objects/playground_swing/playground_swing.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/8-3-conservation-of-energy>: Kinetic and potential energy when only conservative forces do work
<!-- END GENERATED: links -->
