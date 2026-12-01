---
tags: [result, derived]
---

# Ladder: friction needed

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
f = W / (2 * tan(theta))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f` | friction needed at the bottom | `N` |
| `W` | weight of the ladder | `N` |
| `theta` | angle between the ladder and the ground | `rad` |

- **Conditions:** `W > 0`; `theta > 0`; `theta < pi/2`
- **Assumes:** ladder at rest on level ground; no friction at the wall; uniform ladder with nobody on it
- **Doesn't apply to:** a ladder with a person on it; deciding whether a ladder is safe
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the friction needed at the bottom to stop the ladder slipping. A steeper ladder needs less.

## Worked example

A 200 N ladder leans at 60° (made-up values). It needs `200 / (2 × tan(60°)) ≈ 58 N` of friction.

## When it works

The ladder can stay at rest only if `f ≤ μ_s N`, where the normal force `N` is the ladder's weight, `W`. If not, it slips. The formula then gives the friction **needed**, not the actual friction. A person near the top can increase the friction needed a lot. Too steep a ladder can also tip backward.

## Common mistakes

- Using it with a person on the ladder.
- Using it as a safety check for a real ladder.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Ladder against a wall](../../ladder.md)
- **Fields:** [Statics](../../../../fields/field_statics.md), [Tribology](../../../../fields/field_tribology.md)
- **Builds on:** [Balanced forces](../../../../physics/classical_mechanics/statics/force_equilibrium/force_equilibrium.md), [Balanced torques](../../../../physics/classical_mechanics/statics/torque_equilibrium/torque_equilibrium.md)
- **Situations:** [Ladder against a wall: At rest](../../situations/ladder_at_rest.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-2-examples-of-static-equilibrium>: Using force and torque balances
- <https://openstax.org/books/university-physics-volume-1/pages/6-2-friction>: The limit on static friction
<!-- END GENERATED: links -->
