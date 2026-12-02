---
tags: [rule, law]
---

# Drag on a small, slow sphere (Stokes's law)

<!-- BEGIN GENERATED: facts -->
**Law**

```text
F_s = 6 * pi * r * eta * v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_s` | drag force | `N` |
| `r` | radius of the sphere | `m` |
| `eta` | viscosity of the fluid | `Pa*s` |
| `v` | speed of the sphere through the fluid | `m/s` |

- **Conditions:** `r > 0`; `eta > 0`; `v >= 0`
- **Assumes:** smooth sphere; slow, smooth flow with a very small Reynolds number; fluid fills a large space around the sphere
- **Doesn't apply to:** large or fast objects; flow that isn't smooth
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

For very small or very slow objects, such as dust, cells or tiny beads in water, the drag is set by the fluid's **viscosity** and is **proportional to speed**. This is quite different from the drag on a ball or a car, which grows with the square of speed. Both describe the same drag force in different conditions, so never add them together. Stokes's law can be worked out from the theory of slow viscous flow, which isn't in the library yet.

## Worked example

A made-up bead with a radius of `1.0 × 10⁻⁶ m` moves at `1.0 × 10⁻⁵ m/s` through water with a viscosity of `1.0 × 10⁻³ Pa·s`. The drag is `F_s = 6π × 1.0 × 10⁻⁶ × 1.0 × 10⁻³ × 1.0 × 10⁻⁵ = 1.9 × 10⁻¹³ N`.

## When it works

Use it only when the Reynolds number is much less than 1, so the flow is slow and smooth. For larger or faster objects, use the drag rule that grows with the square of speed.

## Common mistakes

- Using it for a ball or car moving through air.
- Using the diameter instead of the radius.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Drag](../drag.md)
- **Also in:** [Condensed matter](../../../condensed_matter/condensed_matter.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md), [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md)
- **Used to derive:** [Diffusion of a small sphere in a liquid (Stokes–Einstein)](../../../condensed_matter/soft_matter/stokes_einstein_diffusion/stokes_einstein_diffusion.md)
- **Describes the same effect as:** [Air drag](../air_drag/air_drag.md)
- **Related:** [Air drag](../air_drag/air_drag.md), [Newton's law of viscosity](../../viscosity/newton_viscosity/newton_viscosity.md), [Reynolds number for a pipe](../../turbulence/reynolds_number/reynolds_number.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-4-drag-force-and-terminal-speed>: Drag on a sphere at very low speed is proportional to speed, radius and viscosity
- <https://openstax.org/books/college-physics-2e/pages/12-6-motion-of-an-object-in-a-viscous-fluid>: Stokes's law for a small, slow sphere, and smooth flow around an object when its Reynolds number is below about 1
<!-- END GENERATED: links -->
