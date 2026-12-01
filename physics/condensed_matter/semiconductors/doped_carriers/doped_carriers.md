---
tags: [rule, derived]
---

# Carriers in an n-type semiconductor

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
n = N_D
p = n_i**2 / N_D
```

| Symbol | Meaning | Unit |
|---|---|---|
| `n` | electrons in each cubic metre | `1/m^3` |
| `N_D` | added donor atoms in each cubic metre | `1/m^3` |
| `p` | holes in each cubic metre | `1/m^3` |
| `n_i` | undoped carrier concentration at this temperature | `1/m^3` |

- **Conditions:** `N_D > 0`; `n_i > 0`
- **Assumes:** every donor gives up one electron; many more donor atoms than undoped carriers; thermal equilibrium and no very heavy doping; no other kind of doping
- **Doesn't apply to:** very low or very high temperatures; very heavy doping
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Donor atoms add electrons, making an **n-type** semiconductor. The number of holes falls so that the product of both stays the same. Lean uses the mass-action rule for doped and undoped material at the same temperature.

## Worked example

With `N_D = 10²²` per m³ and `n_i = 10¹⁶` per m³, there are 10²² electrons and `(10¹⁶)² / 10²² = 10¹⁰` holes per m³ (made-up values).

## When it works

Use it near room temperature in common doped silicon. When very cold, some donors keep their electrons. When very hot, undoped carriers can dominate. For p-type material, swap the roles of electrons and holes.

## Common mistakes

- Thinking n-type material has a negative overall charge. The donor atoms balance the electrons, so it's neutral.
- Using it when `N_D` is close to `n_i`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Semiconductors](../semiconductors.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Electrons and holes in a semiconductor](../mass_action/mass_action.md)
- **Related:** [Carriers in an undoped semiconductor](../intrinsic_concentration/intrinsic_concentration.md), [Built-in voltage of a p–n junction](../built_in_voltage/built_in_voltage.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-6-semiconductors-and-doping>: Doping and majority carriers
<!-- END GENERATED: links -->
