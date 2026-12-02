---
tags: [rule, derived]
---

# CHSH limit for local hidden variables

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
abs(S) <= 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `S` | CHSH value for four experiment settings | none |

- **Assumes:** each result is set locally by shared hidden information; hidden information doesn't depend on the chosen settings; results are between −1 and 1; finite number of hidden states, for this proof
- **Doesn't apply to:** quantum states without these assumptions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This tests whether distant results can be explained by **shared information set in advance**. For settings `a₀, a₁, b₀, b₁`, `S` averages `a₀b₀ + a₀b₁ + a₁b₀ − a₁b₁`. With local hidden variables, it can't be larger than 2 or smaller than −2. Quantum mechanics can reach `2√2`, and experiments have found values beyond 2.

Lean proves the limit for any finite set of hidden states and chances. The limit also works for continuous hidden information.

## Worked example

If every result is 1, `S = 1 + 1 + 1 − 1 = 2`. Quantum mechanics can give up to `2 × √2 ≈ 2.83`.

## When it works

Breaking this limit shows that at least one of these assumptions is wrong. **It doesn't let people send messages faster than light.** Real tests must also account for possible flaws and statistical uncertainty.

## Common mistakes

- Thinking entanglement sends messages instantly.
- Using different hidden information for each setting without checking the assumptions.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Entanglement](../entanglement.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Related:** [Entropy of a quantum state (von Neumann)](../../quantum_information/von_neumann_entropy/von_neumann_entropy.md)

## Sources

- <https://ocw.mit.edu/courses/sts-042-einstein-oppenheimer-feynman-physics-in-the-20th-century-fall-2020/mitsts_042j_f20_lecnote_bellsinequality.pdf>: Bell's inequality, the CHSH value and quantum results above 2
<!-- END GENERATED: links -->
