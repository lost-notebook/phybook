---
tags: [rule, derived]
---

# Fission energy from binding energies

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Q = B_f - B_i
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | energy released | `J` |
| `B_f` | total binding energy of final nuclei | `J` |
| `B_i` | total binding energy of starting nuclei | `J` |

- **Assumes:** same numbers of protons and neutrons before and after; free neutrons have zero binding energy; later radioactive decay and electron changes aren't included
- **Doesn't apply to:** later radioactive decay without additional terms
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Some heavy nuclei can release energy when they split because the new nuclei have more **total binding energy**. Lean uses each side's mass compared with separate protons and neutrons, along with the reaction energy rule. This only explains energy, not how to create a chain reaction or device.

## Worked example

If total binding energy rises by `3.0 × 10⁻¹¹ J`, the split releases `3.0 × 10⁻¹¹ J` (made-up value).

## When it works

Include every final nucleus. Later radioactive decay can change protons and neutrons and release more energy, so it needs another calculation.

## Common mistakes

- Comparing binding energy per particle without using the totals.
- Leaving out one of the final nuclei.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fission](../fission.md)
- **Fields:** [Nuclear Physics](../../../../fields/field_nuclear_physics.md)
- **Builds on:** [Energy released in a nuclear reaction](../../nuclear_reactions/nuclear_reaction_energy/nuclear_reaction_energy.md)
- **Related:** [Nuclear binding energy](../../binding_energy/nuclear_binding_energy/nuclear_binding_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/10-5-fission>: Fission and binding energy
<!-- END GENERATED: links -->
