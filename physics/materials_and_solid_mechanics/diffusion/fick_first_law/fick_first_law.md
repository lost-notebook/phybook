---
tags: [rule, experimental]
---

# Fick's first law

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
J = -D * dc_dx
```

| Symbol | Meaning | Unit |
|---|---|---|
| `J` | amount crossing each square metre every second | `mol/(m^2*s)` |
| `D` | measured diffusion coefficient | `m^2/s` |
| `dc_dx` | rate of change of concentration with position | `mol/m^4` |

- **Conditions:** `D > 0`
- **Assumes:** diffusion in one direction; diffusion depends only on the concentration difference; nothing is carried along by flow
- **Doesn't apply to:** particles also carried by flow or an electric field
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Particles spread from places where there are more of them to places where there are fewer. The minus sign shows that they move **toward lower concentration**.

## Worked example

With `D = 1.0 × 10⁻⁹ m²/s` and a concentration that falls by 100 mol/m³ every metre, `J = 1.0 × 10⁻⁹ × 100 = 1.0 × 10⁻⁷ mol/(m²·s)`, toward the lower concentration (made-up values).

## When it works

Use it when concentration is the only thing driving diffusion. Electric fields, stress or strong interactions between particles can change it.

## Common mistakes

- Dropping the minus sign when direction matters.
- Using it when a flowing fluid also carries the particles.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Diffusion](../diffusion.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md)
- **Used to derive:** [Fick's second law](../fick_second_law/fick_second_law.md)
- **Related:** [Fourier's law for a flat wall](../../../thermodynamics_and_heat_transfer/conduction/fourier_conduction/fourier_conduction.md), [Spread of a randomly moving particle](../../../condensed_matter/soft_matter/brownian_rms_displacement/brownian_rms_displacement.md), [Diffusion and temperature](../diffusion_temperature/diffusion_temperature.md), [Diffusion and mobility (Einstein relation)](../../../statistical_mechanics/kinetic_theory/einstein_relation/einstein_relation.md)

## Sources

- <https://ocw.mit.edu/courses/3-091sc-introduction-to-solid-state-chemistry-fall-2010/e984fbef910102c34ac5ef86f1c939c8_MIT3_091SCF09_aln09.pdf>: Fick's first law
<!-- END GENERATED: links -->
