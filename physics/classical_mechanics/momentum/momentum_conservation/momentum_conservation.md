---
tags: [rule, derived]
---

# Conservation of momentum for two objects

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
p_1i + p_2i = p_1f + p_2f
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p_1i` | starting momentum of object 1 | `kg*m/s` |
| `p_2i` | starting momentum of object 2 | `kg*m/s` |
| `p_1f` | final momentum of object 1 | `kg*m/s` |
| `p_2f` | final momentum of object 2 | `kg*m/s` |

- **Assumes:** no net outside impulse on either object; the objects push on each other for the same time; constant mass
- **Doesn't apply to:** a significant net outside impulse
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When two objects push only on each other, one gains exactly as much momentum as the other loses. Their **total** momentum stays the same, even if kinetic energy doesn't.

## Worked example

A 2.0 kg cart moving at 3.0 m/s hits a still cart (made-up values). The total momentum is 6.0 kg·m/s before and after, if outside forces have almost no effect.

## When it works

Use it when the net outside impulse is very small, such as during a short collision. In two or three dimensions, use it for each direction separately.

## Common mistakes

- Expecting each object's own momentum to stay the same.
- Assuming kinetic energy must also be conserved.
- Forgetting that momentum has a direction.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Momentum](../momentum.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Newton's third law](../../dynamics/newton_third_law/newton_third_law.md), [Impulse](../impulse/impulse.md), [Impulse–momentum theorem](../impulse_momentum_theorem/impulse_momentum_theorem.md)
- **Used to derive:** [Elastic collision along a line](../elastic_collision/elastic_collision.md), [Collision where objects stick together](../inelastic_collision/inelastic_collision.md)
- **Related:** [Conservation of angular momentum](../../rotational_motion/angular_momentum_conservation/angular_momentum_conservation.md), [Momentum from space symmetry](../../../particle_physics_and_quantum_fields/symmetries/translation_symmetry/translation_symmetry.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/9-3-conservation-of-linear-momentum>: Momentum conservation when there is no net outside force
<!-- END GENERATED: links -->
