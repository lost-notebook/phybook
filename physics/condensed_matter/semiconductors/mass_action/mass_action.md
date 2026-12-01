---
tags: [rule, derived]
---

# Electrons and holes in a semiconductor

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
n * p = N_c * N_v * exp(-E_g / (k_B * T))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `n` | electrons in each cubic metre | `1/m^3` |
| `p` | holes in each cubic metre | `1/m^3` |
| `N_c` | effective number of states for electrons | `1/m^3` |
| `N_v` | effective number of states for holes | `1/m^3` |
| `E_g` | band gap | `J` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |

- **Conditions:** `n > 0`; `p > 0`; `k_B > 0`; `T > 0`
- **Assumes:** in thermal equilibrium; doping isn't extremely heavy; the Fermi level is several k_B T away from both bands
- **Doesn't apply to:** semiconductors out of equilibrium; very heavy doping
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Adding more electrons leaves fewer holes, and the other way round. In equilibrium, **their product stays the same** for a given material and temperature. This is the mass-action law. A wider band gap means fewer of both.

Lean starts with `n = N_c e^(−(E_c − E_F)/(k_B T))` and `p = N_v e^(−(E_F − E_v)/(k_B T))`. The Fermi level cancels out, leaving `E_g = E_c − E_v`.

## Worked example

At a fixed temperature, if the electron concentration rises by 1000 times, the hole concentration falls by 1000 times.

## When it works

Use it in equilibrium. Light or an applied voltage can change the product. Very heavy doping needs a fuller model.

## Common mistakes

- Using it for a solar cell in sunlight or a diode with a voltage across it.
- Thinking doping changes the product when doping isn't very heavy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Semiconductors](../semiconductors.md)
- **Also in:** [Statistical mechanics](../../../statistical_mechanics/statistical_mechanics.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md)
- **Used to derive:** [Carriers in an n-type semiconductor](../doped_carriers/doped_carriers.md), [Carriers in an undoped semiconductor](../intrinsic_concentration/intrinsic_concentration.md)

## Sources

- <https://ocw.mit.edu/courses/3-23-electrical-optical-and-magnetic-properties-of-materials-fall-2007/8431866a074746163c599abc9f3d6512_lec13.pdf>: The mass-action law, and the electron and hole formulas it starts from (slides on PDF pages 7 and 8, where N_v is written P_v)
- <https://openstax.org/books/university-physics-volume-3/pages/9-5-band-theory-of-solids>: Band gaps and occupied energy states
<!-- END GENERATED: links -->
