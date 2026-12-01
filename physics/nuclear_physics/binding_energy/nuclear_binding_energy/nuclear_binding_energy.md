---
tags: [rule, derived]
---

# Nuclear binding energy

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E_b = (Z * m_p + N_n * m_n - m_nuc) * c_0**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_b` | nuclear binding energy | `J` |
| `Z` | number of protons | none |
| `m_p` | proton mass | `kg` |
| `N_n` | number of neutrons | none |
| `m_n` | neutron mass | `kg` |
| `m_nuc` | nucleus mass, without electrons | `kg` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `Z >= 0`; `N_n >= 0`; `m_p > 0`; `m_n > 0`; `m_nuc > 0`; `c_0 > 0`
- **Assumes:** nucleus and separated particles are at rest; electron binding energy isn't included
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Binding energy is needed to split a nucleus into separate protons and neutrons. A bound nucleus has **less mass** than its separate parts. Lean compares their rest energies with `γ = 1`.

## Worked example

If the mass difference is `5.0 × 10⁻²⁹ kg`, the binding energy is `5.0 × 10⁻²⁹ × (2.998 × 10⁸)² ≈ 4.5 × 10⁻¹² J` (made-up value).

## When it works

Use nuclear masses throughout. If using atomic masses, count electrons consistently. To compare stability, divide by the total number of protons and neutrons.

## Common mistakes

- Mixing nuclear and atomic masses.
- Thinking binding energy is stored in a nucleus and released when you break it apart. You must add this energy to split it.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Binding energy](../binding_energy.md)
- **Fields:** [Nuclear Physics](../../../../fields/field_nuclear_physics.md)
- **Builds on:** [Relativistic energy](../../../relativity/relativistic_energy_and_momentum/relativistic_energy/relativistic_energy.md)
- **Related:** [Fission energy from binding energies](../../fission/fission_energy/fission_energy.md), [Energy released in a nuclear reaction](../../nuclear_reactions/nuclear_reaction_energy/nuclear_reaction_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/10-2-nuclear-binding-energy>: Mass difference and binding energy
<!-- END GENERATED: links -->
