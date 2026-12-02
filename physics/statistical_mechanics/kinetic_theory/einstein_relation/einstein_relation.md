---
tags: [rule, law]
---

# Diffusion and mobility (Einstein relation)

<!-- BEGIN GENERATED: facts -->
**Law**

```text
D = mu_m * k_B * T
```

| Symbol | Meaning | Unit |
|---|---|---|
| `D` | diffusion coefficient | `m^2/s` |
| `mu_m` | mobility, the drift speed for each newton of steady force | `m/(N*s)` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |

- **Conditions:** `mu_m > 0`; `k_B > 0`; `T > 0`
- **Assumes:** particles in a fluid at a steady temperature; thermal equilibrium; drift speed is proportional to the force
- **Doesn't apply to:** particles far from equilibrium; strong forces where drift speed isn't proportional to force
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Particles in a fluid wander randomly because molecules keep hitting them. The same collisions also slow them down when they're pushed. So **how fast they spread** and **how easily they drift** are linked, and the link is the temperature. Feynman derives it from the balance between drifting and spreading in thermal equilibrium.

## Worked example

A made-up particle has a mobility of `5.0 × 10⁷ m/(N·s)` at 300 K. Its diffusion coefficient is `D = 5.0 × 10⁷ × 1.38 × 10⁻²³ × 300 = 2.1 × 10⁻¹³ m²/s`.

## When it works

It holds for particles in thermal equilibrium when the drift speed is proportional to the force. It doesn't hold for strongly driven particles or out of equilibrium.

## Common mistakes

- Using mobility per volt (electrical mobility) instead of per newton.
- Using a temperature in Celsius.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Kinetic theory](../kinetic_theory.md)
- **Also in:** [Condensed matter](../../../condensed_matter/condensed_matter.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md), [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md)
- **Used to derive:** [Diffusion of a small sphere in a liquid (Stokes–Einstein)](../../../condensed_matter/soft_matter/stokes_einstein_diffusion/stokes_einstein_diffusion.md)
- **Related:** [Fick's first law](../../../materials_and_solid_mechanics/diffusion/fick_first_law/fick_first_law.md)

## Sources

- <https://www.feynmanlectures.caltech.edu/I_43.html>: Diffusion coefficient equals mobility times kT, with mobility defined as drift speed per force
<!-- END GENERATED: links -->
