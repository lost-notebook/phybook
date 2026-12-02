---
tags: [rule, law]
---

# Height a liquid climbs in a narrow tube

<!-- BEGIN GENERATED: facts -->
**Law**

```text
h = 2 * gamma * cos(theta) / (rho * g * r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `h` | height the liquid rises above the level outside | `m` |
| `gamma` | surface tension | `N/m` |
| `theta` | contact angle between the liquid and the tube wall | `rad` |
| `rho` | density of the liquid | `kg/m^3` |
| `g` | gravitational acceleration | `m/s^2` |
| `r` | inside radius of the tube | `m` |

- **Conditions:** `rho > 0`; `g > 0`; `r > 0`; `theta >= 0`; `theta <= pi`
- **Assumes:** narrow round tube; liquid not moving; uniform gravity
- **Doesn't apply to:** wide tubes; moving liquids
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Liquids that wet a surface, like water on clean glass, **climb up narrow tubes**. The narrower the tube, the higher they climb. This helps water move through paper and soil. If the liquid doesn't wet the tube, like mercury on glass, the angle is more than 90° and the level is pushed down instead.

## Worked example

Made-up water with `gamma = 0.073 N/m` and a contact angle of 0° rises in a tube with a radius of `1.0 × 10⁻⁴ m`. The height is `h = 2 × 0.073 × cos(0°) / (1000 × 9.81 × 1.0 × 10⁻⁴) = 0.15 m`.

## When it works

Use it for narrow round tubes and liquids that aren't moving. It doesn't work for wide tubes. A dirty tube changes the contact angle and the height.

## Common mistakes

- Using the diameter instead of the radius.
- Using a contact angle in degrees inside a calculation that expects radians.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Soft matter](../soft_matter.md)
- **Also in:** [Fluid dynamics](../../../fluid_dynamics/fluid_dynamics.md)
- **Fields:** [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md), [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Related:** [Surface tension](../surface_tension/surface_tension.md), [Pressure with depth](../../../fluid_dynamics/pressure/hydrostatic_pressure/hydrostatic_pressure.md)

## Sources

- <https://openstax.org/books/college-physics-2e/pages/11-8-cohesion-and-adhesion-in-liquids-surface-tension-and-capillary-action>: Rise of a liquid in a narrow tube
<!-- END GENERATED: links -->
