---
tags: [rule, definition]
---

# Impulse

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
J = F_avg * dt
```

| Symbol | Meaning | Unit |
|---|---|---|
| `J` | impulse along one direction | `N*s` |
| `F_avg` | average force along the same direction | `N` |
| `dt` | time the force acts for | `s` |

- **Conditions:** `dt > 0`
- **Assumes:** F_avg is the average force over that time
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Impulse combines how hard a force acts with how long it acts. A small force over a long time can have the same effect as a large force over a short time.

## Worked example

A bat pushes a ball with an average force of 600 N for 0.010 s (made-up values). The impulse is `600 × 0.010 = 6.0 N·s`.

## When it works

Use the average force **over time**, not over distance. If the force changes, the impulse is the area under a graph of force against time.

## Common mistakes

- Using the largest force instead of the average.
- Mixing up milliseconds and seconds.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Momentum](../momentum.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Used to derive:** [Impulse–momentum theorem](../impulse_momentum_theorem/impulse_momentum_theorem.md), [Conservation of momentum for two objects](../momentum_conservation/momentum_conservation.md)
- **Related:** [Blast impulse on each square metre](../../../fluid_dynamics/explosions_and_blast_waves/blast_impulse/blast_impulse.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/9-2-impulse-and-collisions>: Impulse from average force and time
<!-- END GENERATED: links -->
