---
tags: [rule, derived]
---

# Diffusion of a small sphere in a liquid (Stokes–Einstein)

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
D = k_B * T / (6 * pi * eta * r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `D` | diffusion coefficient | `m^2/s` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |
| `eta` | viscosity of the liquid | `Pa*s` |
| `r` | radius of the sphere | `m` |

- **Conditions:** `T > 0`; `eta > 0`; `r > 0`
- **Assumes:** sphere much bigger than the liquid's molecules; slow, smooth flow around it; few spheres, far apart; thermal equilibrium
- **Doesn't apply to:** molecules about as small as the liquid's molecules; crowded suspensions; spheres near walls
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Combining the Einstein relation with Stokes's law gives how fast a small sphere spreads out in a liquid. **Bigger spheres and thicker liquids spread more slowly**, and warmer liquids spread faster. It's used to work out the size of particles and large molecules from how they move.

## Worked example

A made-up bead with a radius of `1.0 × 10⁻⁶ m` sits in water at 300 K with a viscosity of `1.0 × 10⁻³ Pa·s`. Then `D = 1.38 × 10⁻²³ × 300 / (6π × 1.0 × 10⁻³ × 1.0 × 10⁻⁶) = 2.2 × 10⁻¹³ m²/s`.

## When it works

Use it for spheres much bigger than the liquid's molecules, far from walls and from each other. It is less accurate for very small molecules, odd shapes or crowded liquids.

## Common mistakes

- Using it for molecules about as small as the liquid's own molecules.
- Using it near a wall or in a crowded suspension.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Soft matter](../soft_matter.md)
- **Fields:** [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md), [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md)
- **Builds on:** [Diffusion and mobility (Einstein relation)](../../../statistical_mechanics/kinetic_theory/einstein_relation/einstein_relation.md), [Drag on a small, slow sphere (Stokes's law)](../../../fluid_dynamics/drag/stokes_law/stokes_law.md)
- **Related:** [Spread of a randomly moving particle](../brownian_rms_displacement/brownian_rms_displacement.md)

## Sources

- <https://www.feynmanlectures.caltech.edu/I_43.html>: Diffusion coefficient equals mobility times kT
- <https://openstax.org/books/university-physics-volume-1/pages/6-4-drag-force-and-terminal-speed>: Drag on a slow sphere, which sets its mobility
<!-- END GENERATED: links -->
