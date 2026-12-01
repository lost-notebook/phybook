---
tags: [rule, experimental]
---

# Diffusion and temperature

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
D = D_0 * exp(-Q / (R * T))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `D` | diffusion coefficient | `m^2/s` |
| `D_0` | measured constant | `m^2/s` |
| `Q` | measured activation energy | `J/mol` |
| `R` | gas constant | `J/(mol*K)` |
| `T` | absolute temperature | `K` |

- **Conditions:** `D_0 > 0`; `Q > 0`; `R > 0`; `T > 0`
- **Assumes:** one kind of diffusion dominates; D_0 and Q are constant over this temperature range
- **Doesn't apply to:** temperatures where another kind of diffusion dominates
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Atoms need energy to move through a solid. A small rise in temperature can make diffusion **much** faster.

## Worked example

With `D_0 = 1.0 × 10⁻⁵ m²/s` and `Q = 150 000 J/mol`, at 1000 K, `D = 1.0 × 10⁻⁵ × e^(−150000 / (8.314 × 1000)) ≈ 1.5 × 10⁻¹³ m²/s` (made-up values).

## When it works

Use values from tests in the same temperature range. Different kinds of diffusion can dominate at different temperatures.

## Common mistakes

- Using Celsius instead of kelvin.
- Using kJ/mol without converting to J/mol.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Diffusion](../diffusion.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md)
- **Related:** [Fick's first law](../fick_first_law/fick_first_law.md), [Power-law creep](../../creep/power_law_creep/power_law_creep.md), [Reaction speed and temperature (Arrhenius)](../../../thermodynamics_and_heat_transfer/combustion/reaction_rate_constant/reaction_rate_constant.md)

## Sources

- <https://ocw.mit.edu/courses/3-091sc-introduction-to-solid-state-chemistry-fall-2010/e984fbef910102c34ac5ef86f1c939c8_MIT3_091SCF09_aln09.pdf>: How diffusion changes with temperature
<!-- END GENERATED: links -->
