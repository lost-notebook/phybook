---
tags: [rule, derived]
---

# Fick's second law

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
c_t = D * c_xx
```

| Symbol | Meaning | Unit |
|---|---|---|
| `c_t` | rate of change of concentration over time | `mol/(m^3*s)` |
| `D` | constant diffusion coefficient | `m^2/s` |
| `c_xx` | second rate of change of concentration with position | `mol/m^5` |

- **Conditions:** `D > 0`
- **Assumes:** diffusion in one direction; constant diffusion coefficient; particles aren't created or destroyed
- **Doesn't apply to:** a diffusion coefficient that changes with position; chemical reactions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This shows how concentration changes as particles spread. Peaks get lower and dips fill in. Lean uses **conservation of particles**, `c_t = −J_x`, and Fick's first law.

## Worked example

At a point where `D = 1.0 × 10⁻⁹ m²/s` and `c_xx = −5.0 × 10⁶ mol/m⁵`, concentration falls at `1.0 × 10⁻⁹ × 5.0 × 10⁶ = 0.0050 mol/(m³·s)` (made-up values).

## When it works

Use it when the diffusion coefficient is constant. If it changes with concentration or position, keep it inside the derivative.

## Common mistakes

- Using it when the diffusion coefficient changes a lot.
- Forgetting any chemical reaction that adds or removes particles.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Diffusion](../diffusion.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md)
- **Builds on:** [Fick's first law](../fick_first_law/fick_first_law.md)
- **Related:** [Gaussian pollution plume without ground reflection](../../../earth_and_environmental_physics/pollution/gaussian_plume/gaussian_plume.md)

## Sources

- <https://ocw.mit.edu/courses/3-091sc-introduction-to-solid-state-chemistry-fall-2010/e984fbef910102c34ac5ef86f1c939c8_MIT3_091SCF09_aln09.pdf>: Fick's second law for diffusion that changes over time
<!-- END GENERATED: links -->
