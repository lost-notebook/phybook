---
tags: [rule, derived]
---

# Carriers in an undoped semiconductor

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
n_i = sqrt(N_c * N_v) * exp(-E_g / (2 * k_B * T))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `n_i` | electrons, and also holes, in each cubic metre | `1/m^3` |
| `N_c` | effective number of states for electrons | `1/m^3` |
| `N_v` | effective number of states for holes | `1/m^3` |
| `E_g` | band gap | `J` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |

- **Conditions:** `N_c > 0`; `N_v > 0`; `k_B > 0`; `T > 0`
- **Assumes:** undoped semiconductor in thermal equilibrium; the Fermi level is several k_B T away from both bands
- **Doesn't apply to:** doped semiconductors
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In an undoped semiconductor, every electron that jumps across the band gap leaves a hole, so there are equal numbers of both. Their number rises **quickly** with temperature. Lean uses equal numbers in the mass-action rule.

## Worked example

Silicon has `E_g ≈ 1.12 eV`. At 300 K, its undoped concentration is about 10¹⁶ per m³. That's tiny compared with the roughly `5 × 10²⁸` atoms per m³.

## When it works

`N_c` and `N_v` also change with temperature, so use values for that temperature.

## Common mistakes

- Leaving out the 2 in the exponent.
- Mixing electronvolts and joules.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Semiconductors](../semiconductors.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md)
- **Builds on:** [Electrons and holes in a semiconductor](../mass_action/mass_action.md)
- **Related:** [Carriers in an n-type semiconductor](../doped_carriers/doped_carriers.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-6-semiconductors-and-doping>: Undoped semiconductors and their carriers
<!-- END GENERATED: links -->
