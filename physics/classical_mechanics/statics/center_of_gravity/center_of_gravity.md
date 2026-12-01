---
tags: [rule, derived]
---

# Centre of gravity

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
x_cg = x_cm
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x_cg` | position of the centre of gravity | `m` |
| `x_cm` | position of the centre of mass | `m` |

- **Assumes:** uniform gravity; two parts, for this proof
- **Doesn't apply to:** objects large enough for gravity to vary across them
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The centre of gravity is where all the weight can be treated as acting when you work out torques. In uniform gravity, it's at the **centre of mass**. This is true for any number of parts, but **the proof covers two**.

## Worked example

A 10 N block at 0 m and a 30 N block at 4.0 m are in uniform gravity (made-up values). The centre of gravity is at `(10 × 0 + 30 × 4.0) / 40 = 3.0 m`, the same as the centre of mass.

## When it works

It works for everyday objects. In very large structures in space, gravity can vary enough to separate the two points.

## Common mistakes

- Placing it at the middle of an object whose mass isn't evenly spread.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Statics](../statics.md)
- **Fields:** [Statics](../../../../fields/field_statics.md)
- **Builds on:** [Weight](../../forces/weight/weight.md), [Centre of mass of two objects](../../momentum/center_of_mass/center_of_mass.md)
- **Situations:** [Ladder against a wall: At rest](../../../../objects/ladder/situations/ladder_at_rest.md)
- **Objects:** [Ladder against a wall](../../../../objects/ladder/ladder.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-1-conditions-for-static-equilibrium>: Centre of gravity and centre of mass in uniform gravity
<!-- END GENERATED: links -->
