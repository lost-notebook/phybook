---
tags: [rule, derived]
---

# Two equal bars holding a load

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F = W / (2 * sin(theta))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | size of the force in each bar | `N` |
| `W` | load pulling down on the joint | `N` |
| `theta` | angle of each bar above horizontal | `rad` |

- **Conditions:** `theta > 0`; `theta <= pi/2`; `W > 0`
- **Assumes:** joint at rest; identical bars at the same angle; bars connected by pins and carrying force only along their length; bar weight can be ignored
- **Doesn't apply to:** joints that aren't symmetrical
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Two sloping bars share a load hanging where they meet. **The flatter they are, the larger the force in each one.** If they go up from the joint, they're pulled. If they go down, they're squashed.

## Worked example

Two bars at 30° hold a 100 N load (made-up values). Each carries `100 / (2 × sin(30°)) = 100 N`.

## When it works

Use it for a symmetrical joint. Other joints need separate horizontal and vertical force balances. Bars being squashed can buckle, so check that too.

## Common mistakes

- Assuming each bar always carries half the load.
- Ignoring buckling when a bar is being squashed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Statics](../statics.md)
- **Fields:** [Statics](../../../../fields/field_statics.md)
- **Builds on:** [Balanced forces](../force_equilibrium/force_equilibrium.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-2-examples-of-static-equilibrium>: Using force and torque balances
<!-- END GENERATED: links -->
