---
tags: [rule, derived]
---

# Impulse–momentum theorem

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
J = p_f - p_i
```

| Symbol | Meaning | Unit |
|---|---|---|
| `J` | impulse from the net force | `N*s` |
| `p_f` | final momentum | `kg*m/s` |
| `p_i` | starting momentum | `kg*m/s` |

- **Assumes:** constant mass; the impulse is from the net force; constant net force, for this proof
- **Doesn't apply to:** changing mass
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The impulse from the net force equals the change in momentum. This is why airbags help: they spread the same change in momentum over a longer time, so the average force is smaller.

The theorem also works for changing forces. **This proof covers only a constant net force.**

## Worked example

A 2.0 kg ball goes from rest to 3.0 m/s (made-up values). The impulse is `6.0 − 0 = 6.0 N·s`.

## When it works

Include the impulse from every outside force. In a short collision, forces such as weight may be small enough to ignore.

## Common mistakes

- Getting the sign wrong when an object bounces back. Its momentum changes by more than if it had simply stopped.
- Leaving out an outside force that matters.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Momentum](../momentum.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md), [Average acceleration](../../motion/average_acceleration/average_acceleration.md), [Impulse](../impulse/impulse.md), [Momentum](../linear_momentum/linear_momentum.md)
- **Used to derive:** [Conservation of momentum for two objects](../momentum_conservation/momentum_conservation.md)
- **Situations:** [Ball: Bouncing on a floor, with air drag ignored](../../../../objects/ball/situations/ball_bouncing.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/9-2-impulse-and-collisions>: Impulse equals the change in momentum
<!-- END GENERATED: links -->
