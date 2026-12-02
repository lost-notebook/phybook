---
tags: [rule, definition]
---

# Entropy of a quantum state (von Neumann)

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
S = -sum_i w_i * log(w_i)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `S` | entropy of the quantum state, in nats | none |
| `w_i` | eigenvalue i of the density matrix | none |

- **Conditions:** `w_i >= 0`; `sum of w_i = 1`
- **Assumes:** the eigenvalues of the density matrix are known; they add up to 1; eigenvalues of zero add nothing
- **Doesn't apply to:** lists of chances that aren't eigenvalues of the density matrix
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the quantum version of information entropy. It is **0 for a pure state** and largest when the state is completely mixed. For one part of an entangled pair, it measures **how entangled** the pair is.

## Worked example

A made-up qubit state has eigenvalues 0.50 and 0.50. Its entropy is `S = −2 × 0.50 × ln(0.50) = 0.69` nats, which is 1 bit.

## When it works

It needs the eigenvalues of the density matrix, not just any list of chances. It uses natural logs here; divide by ln 2 to get bits. Multiply by the Boltzmann constant to get the entropy used in thermodynamics.

## Common mistakes

- Using chances from a mix of states that aren't orthogonal, instead of the eigenvalues.
- Mixing up nats and bits.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum information](../quantum_information.md)
- **Fields:** [Quantum Information](../../../../fields/field_quantum_information.md), [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Related:** [Information entropy (Shannon)](../shannon_entropy/shannon_entropy.md), [Boltzmann's entropy formula](../../../statistical_mechanics/microstates/boltzmann_entropy/boltzmann_entropy.md), [CHSH limit for local hidden variables](../../entanglement/chsh_limit/chsh_limit.md)

## Sources

- <https://ocw.mit.edu/courses/22-51-quantum-theory-of-radiation-interactions-fall-2012/00e219fe9b8a81b64613f1428e87cb00_MIT22_51F12_Ch7.pdf>: Von Neumann entropy of a density matrix, and its largest value log N
<!-- END GENERATED: links -->
