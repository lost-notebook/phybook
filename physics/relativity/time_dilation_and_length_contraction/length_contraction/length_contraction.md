---
tags: [rule, derived]
---

# Length contraction

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
L = L_0 / gam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `L` | length along the motion, measured in the other frame | `m` |
| `L_0` | length in the object's own frame (proper length) | `m` |
| `gam` | Lorentz factor | none |

- **Conditions:** `L_0 > 0`; `gam >= 1`
- **Assumes:** object moves at constant velocity; length is along the motion; both ends are measured at the same time in the other frame
- **Doesn't apply to:** lengths at right angles to the motion; strong gravity
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A moving object has a shorter length **along its motion** when measured in another frame. Lean compares its travel time in both frames, using time dilation.

## Worked example

At `0.60c_0`, a 10 m rod measures `10 / 1.25 = 8.0 m` along its motion (made-up length).

## When it works

Lengths at right angles to the motion don't change. Measure both ends at the same time **in the same frame**. What you see can look different because light takes time to reach you.

## Common mistakes

- Contracting lengths at right angles to the motion.
- Confusing a measurement with how an object looks.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Time dilation and length contraction](../time_dilation_and_length_contraction.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md)
- **Builds on:** [Time dilation](../time_dilation/time_dilation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-4-length-contraction>: Length contraction
<!-- END GENERATED: links -->
