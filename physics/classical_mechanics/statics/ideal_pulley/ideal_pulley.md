---
tags: [rule, derived]
---

# Ideal pulley system

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F = W / n
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | pull on the rope | `N` |
| `W` | load, including the moving pulley | `N` |
| `n` | number of rope sections supporting the load | none |

- **Conditions:** `W > 0`; `n >= 1`
- **Assumes:** light rope and pulleys that turn freely; all supporting rope sections are vertical; load at rest or moving at a steady speed
- **Doesn't apply to:** safe lifting limits
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A single rope without friction has the same tension all the way along, so each section holding the load takes an equal share. With `n` sections, you must pull `n` times as much rope.

## Worked example

Four rope sections support a 200 N load (made-up values). You pull with `200 / 4 = 50 N`.

## When it works

Count only the sections that support the moving part. Real pulleys have friction, so you need to pull harder. **This doesn't give a safe lifting load.**

## Common mistakes

- Counting the section you pull when it doesn't support the moving part.
- Using it as a safe load limit.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Statics](../statics.md)
- **Fields:** [Statics](../../../../fields/field_statics.md)
- **Builds on:** [Balanced forces](../force_equilibrium/force_equilibrium.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-2-examples-of-static-equilibrium>: Using force and torque balances
<!-- END GENERATED: links -->
