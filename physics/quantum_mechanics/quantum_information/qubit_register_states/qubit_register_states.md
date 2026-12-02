---
tags: [rule, derived]
---

# Number of basis states of several qubits

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
N_s = 2**n
```

| Symbol | Meaning | Unit |
|---|---|---|
| `N_s` | number of basis states, the size of the state space | none |
| `n` | number of qubits | none |

- **Conditions:** `n >= 1`
- **Assumes:** each qubit has two basis states; the qubits are combined with the tensor product
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Each extra qubit **doubles** the number of basis states. So 10 qubits have 1024, and the number grows very quickly as qubits are added.

## Worked example

A made-up register of 10 qubits has `N_s = 2¹⁰ = 1024` basis states.

## When it works

It counts basis states, not the number of qubits.

## Common mistakes

- Adding the sizes of the spaces instead of multiplying them.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum information](../quantum_information.md)
- **Fields:** [Quantum Information](../../../../fields/field_quantum_information.md)

## Sources

- <https://ocw.mit.edu/courses/18-435j-quantum-computation-fall-2003/d43f1dff422e9519bfab3d63a339a1a4_qc_lec05.pdf>: n qubits have a 2^n-dimensional state space
- <https://ocw.mit.edu/courses/18-435j-quantum-computation-fall-2003/c1095b496b364b56aaa0cbb2d725234a_qc_lec02.pdf>: The tensor product of spaces of size k and l has size kl
<!-- END GENERATED: links -->
