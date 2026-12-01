---
tags: [rule, law]
---

# First-order quantum energy change

<!-- BEGIN GENERATED: facts -->
**Law**

```text
E_1 = sum of conj(psi_i) * V_ij * psi_j over i and j
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_1` | first-order energy change | `J` |
| `psi_i` | part i of the unchanged, normalised state | none |
| `V_ij` | part ij of the added energy matrix, including its strength | `J` |

- **Conditions:** `sum of abs(psi_i)**2 = 1`; `V is Hermitian`
- **Assumes:** small, unchanging added energy; starting energy isn't shared by another state; state is normalised
- **Doesn't apply to:** states that share the same starting energy; large changes
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When a system changes slightly, its first energy change is the average of the added energy in the **unchanged state**. You don't need the new state to find it. The Lean version covers a finite number of basis states.

## Worked example

If a normalised two-state system is in state 1 and `V₁₁ = 0.010 eV`, its first-order energy change is 0.010 eV (made-up value).

## When it works

If several states have the same starting energy, use a method that first chooses the right mix of them. Larger changes may need more terms.

## Common mistakes

- Using it without changes when states have the same energy.
- Forgetting to normalise the state.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Perturbation theory](../perturbation_theory.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Related:** [Time-independent Schrödinger equation](../../schrodinger_equation/schrodinger_time_independent/schrodinger_time_independent.md)

## Sources

- <https://ocw.mit.edu/courses/8-06-quantum-physics-iii-spring-2018/a0889c5ca8a479c3e56c544d646fb770_MIT8_06S18ch1.pdf>: First-order perturbation theory for a state with its own energy
<!-- END GENERATED: links -->
