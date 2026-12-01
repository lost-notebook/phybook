---
tags: [rule, definition]
---

# Walking Froude number

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Fr = v**2 / (g * L)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Fr` | Froude number for walking | none |
| `v` | walking speed | `m/s` |
| `g` | strength of gravity | `m/s^2` |
| `L` | leg length | `m` |

- **Conditions:** `v >= 0`; `g > 0`; `L > 0`
- **Assumes:** average walking speed; leg length is measured in the same way for each comparison
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This helps compare walking speeds for people with different leg lengths, or when gravity is different.

## Worked example

Someone with 0.90 m legs walks at 1.4 m/s, with `g = 9.81 m/s²` (made-up values). Their Froude number is `1.4² / (9.81 × 0.90) ≈ 0.22`.

## When it works

Other fields define Froude numbers differently. Some use the square root of this value.

## Common mistakes

- Comparing values from different definitions.
- Using it as the exact speed at which everyone starts to run.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Body mechanics](../body_mechanics.md)
- **Fields:** [Biomechanics](../../../../fields/field_biomechanics.md)
- **Related:** [Simple walking speed limit](../walking_speed_limit/walking_speed_limit.md)

## Sources

- <https://web.mit.edu/aeroastro/www/people/dnewman/pdf2/Exoskeleton%20Energetics_2017.pdf>: Froude number for walking and running, including in lower gravity
<!-- END GENERATED: links -->
