---
tags: [rule, definition]
---

# Measurement chances for a qubit

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
P_0 = a**2
P_1 = b**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P_0` | chance of measuring 0 | none |
| `P_1` | chance of measuring 1 | none |
| `a` | size of the amplitude for 0 | none |
| `b` | size of the amplitude for 1 | none |

- **Conditions:** `a >= 0`; `b >= 0`; `a**2 + b**2 = 1`
- **Assumes:** pure state of one qubit; measured in the 0 and 1 basis; a**2 + b**2 = 1
- **Doesn't apply to:** mixed states; measurements in other bases
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A **qubit** can be in a mix of 0 and 1. When it is measured, it gives 0 or 1 at random, with chances set by the **squares** of its two amplitudes. The squares must add up to 1.

## Worked example

A made-up qubit has `a = 0.60` and `b = 0.80`. The chances are `P_0 = 0.60² = 0.36` and `P_1 = 0.80² = 0.64`, which add up to 1.

## When it works

It uses only the sizes of the amplitudes. Their phases don't change these chances, but they do matter for measurements in other bases and for interference. It doesn't cover mixed states.

## Common mistakes

- Using the amplitude itself as the chance, without squaring it.
- Forgetting that the squares must add up to 1.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum information](../quantum_information.md)
- **Fields:** [Quantum Information](../../../../fields/field_quantum_information.md), [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Used to derive:** [Measurement chances from the Bloch sphere angle](../qubit_bloch_probabilities/qubit_bloch_probabilities.md)
- **Related:** [Probability of finding a particle](../../quantum_states/position_probability/position_probability.md)

## Sources

- <https://ocw.mit.edu/courses/6-050j-information-and-entropy-spring-2008/502ff1e787fde800e79934be5b5dc508_MIT6_050JS08_chapter13.pdf>: A qubit state, its normalisation and its measurement chances
<!-- END GENERATED: links -->
