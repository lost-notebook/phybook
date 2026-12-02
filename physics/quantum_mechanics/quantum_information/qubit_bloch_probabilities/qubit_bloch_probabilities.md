---
tags: [rule, derived]
---

# Measurement chances from the Bloch sphere angle

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P_0 = cos(theta/2)**2
P_1 = sin(theta/2)**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P_0` | chance of measuring 0 | none |
| `P_1` | chance of measuring 1 | none |
| `theta` | angle from the top of the Bloch sphere | `rad` |

- **Conditions:** `theta >= 0`; `theta <= pi`
- **Assumes:** pure state of one qubit; measured in the 0 and 1 basis
- **Doesn't apply to:** mixed states
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Any pure qubit state can be drawn as a point on a sphere, the **Bloch sphere**. The top is 0 and the bottom is 1. The angle from the top sets the chances. Note the **half angle**: the equator, at 90°, gives an even 50–50 chance.

## Worked example

A made-up state at `theta = 90°` gives `P_0 = cos(45°)² = 0.50`.

## When it works

Use it for pure states measured in the 0 and 1 basis. The other angle on the sphere, around the vertical axis, doesn't change these chances.

## Common mistakes

- Forgetting to halve the angle.
- Using it for mixed states, which sit inside the sphere.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum information](../quantum_information.md)
- **Fields:** [Quantum Information](../../../../fields/field_quantum_information.md)
- **Builds on:** [Measurement chances for a qubit](../qubit_probabilities/qubit_probabilities.md)

## Sources

- <https://ocw.mit.edu/courses/22-51-quantum-theory-of-radiation-interactions-fall-2012/fb8b6e60579e7a4e1584e44e597c7c05_MIT22_51F12_Ch4.pdf>: A qubit written with the Bloch sphere angles, and its measurement chances
<!-- END GENERATED: links -->
