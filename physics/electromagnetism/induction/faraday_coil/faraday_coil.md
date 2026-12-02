---
tags: [rule, derived]
---

# Faraday's law for a coil

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
emf = -N * dPhi
```

| Symbol | Meaning | Unit |
|---|---|---|
| `emf` | voltage generated around the coil | `V` |
| `N` | number of turns | none |
| `dPhi` | rate of change of flux through each turn | `V` |

- **Conditions:** `N > 0`
- **Assumes:** the coil doesn't move or change shape; the same changing flux passes through every turn
- **Doesn't apply to:** moving coils, for this proof
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Changing magnetic flux through a coil generates a voltage. More turns generate more. The minus sign is **Lenz's law**: the voltage opposes the change in flux.

Faraday's law also works for moving coils. **This proof covers only a coil that doesn't move**, using Maxwell's equations.

## Worked example

The flux through each turn of a 100-turn coil changes at 0.020 Wb/s (made-up values). The generated voltage is `100 × 0.020 = 2.0 V`. Use Lenz's law to find its direction.

## When it works

Use the flux through **one** turn. If some of the flux misses some turns, add up the flux through each one.

## Common mistakes

- Using the total flux and also multiplying by the number of turns.
- Thinking a steady flux through a still coil generates a voltage.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Induction](../induction.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Maxwell's equations (integral form)](../../maxwells_equations/maxwell_equations/maxwell_equations.md)
- **Used to derive:** [Voltage across a moving rod](../motional_emf/motional_emf.md), [Ideal transformer](../transformer/transformer.md)
- **Related:** [Magnetic flux](../magnetic_flux/magnetic_flux.md), [Inductance](../inductance/inductance.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/13-1-faradays-law>: Faraday's law for a coil with several turns
- <https://openstax.org/books/university-physics-volume-2/pages/13-2-lenzs-law>: Lenz's law and what the minus sign means
<!-- END GENERATED: links -->
