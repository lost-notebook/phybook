---
tags: [rule, derived]
---

# Electrons in a subshell

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
N_s = 2 * (2 * l + 1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `N_s` | most electrons allowed | none |
| `l` | orbital number: 0, 1, 2, ... | none |

- **Conditions:** `l is a whole number from 0`
- **Assumes:** each electron has its own set of quantum numbers; independent-electron model of an atom
- **Doesn't apply to:** the order in which subshells fill
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

No two electrons in an atom can have exactly the same quantum numbers. There are `2l + 1` orbitals in a subshell, numbered from `−l` to `l`, and **two spin states in each**. This helps explain the periodic table.

## Worked example

For a p subshell, `l = 1`, so it can hold `2 × (2 × 1 + 1) = 6` electrons.

## When it works

It gives the number of places, not the order in which electrons fill them. Interactions make that order more complex.

## Common mistakes

- Using it as the capacity of a whole shell.
- Forgetting the two spin states.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Many-electron atoms](../many_electron_atoms.md)
- **Also in:** [Quantum mechanics](../../../quantum_mechanics/quantum_mechanics.md)
- **Fields:** [Atomic and Molecular Physics](../../../../fields/field_atomic_and_molecular_physics.md)
- **Related:** [Electron spin component](../../../quantum_mechanics/angular_momentum_and_spin/electron_spin/electron_spin.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/8-4-the-exclusion-principle-and-the-periodic-table>: The exclusion principle and subshells
<!-- END GENERATED: links -->
