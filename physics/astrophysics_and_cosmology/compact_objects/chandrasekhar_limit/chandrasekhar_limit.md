---
tags: [rule, law]
---

# Chandrasekhar white-dwarf mass limit

<!-- BEGIN GENERATED: facts -->
**Law**

```text
M_ch = k_ch * M_s
```

| Symbol | Meaning | Unit |
|---|---|---|
| `M_ch` | approximate mass limit | `kg` |
| `k_ch` | numerical factor, about 1.4 for this model | none |
| `M_s` | mass of the Sun | `kg` |

- **Conditions:** `k_ch > 0`; `M_s > 0`
- **Assumes:** carbon–oxygen-like white dwarf that doesn't spin; cold electrons support the star; small corrections are ignored
- **Doesn't apply to:** an exact limit for every white dwarf
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Electron pressure supports a white dwarf, but only up to a **largest mass**. Above that limit in this model, it can't stay a stable white dwarf. This is a model result, not a value that's identical for every star.

## Worked example

With the Sun's mass of `1.99 × 10³⁰ kg`, the limit is `1.4 × 1.99 × 10³⁰ ≈ 2.8 × 10³⁰ kg`.

## When it works

What the star is made of, its spin and other effects change the limit. A growing white dwarf may start exploding before reaching it.

## Common mistakes

- Treating 1.4 solar masses as exact.
- Thinking every white dwarf that gains mass becomes a neutron star.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Compact objects](../compact_objects.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md), [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Related:** [Fermi energy of free electrons](../../../condensed_matter/electron_bands/fermi_energy/fermi_energy.md)

## Sources

- <https://openstax.org/books/astronomy-2e/pages/23-1-the-death-of-low-mass-stars>: White dwarfs and the Chandrasekhar limit
<!-- END GENERATED: links -->
