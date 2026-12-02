---
tags: [rule, definition]
---

# Surface tension

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
gamma = F / L
```

| Symbol | Meaning | Unit |
|---|---|---|
| `gamma` | surface tension | `N/m` |
| `F` | force from the stretched liquid surface | `N` |
| `L` | length of the edge the force acts along | `m` |

- **Conditions:** `L > 0`; `F >= 0`
- **Assumes:** clean liquid surface; steady temperature
- **Doesn't apply to:** surfaces whose make-up keeps changing
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A liquid's surface acts like a **stretched skin**. Surface tension is how hard it pulls along each metre of its edge. It lets insects walk on water and makes small drops round.

## Worked example

A made-up wire frame pulls on a liquid surface along an edge `0.050 m` long with a force of `3.6 × 10⁻³ N`. The surface tension is `gamma = 3.6 × 10⁻³ / 0.050 = 0.072 N/m`.

## When it works

It depends on the liquid and its temperature, and soap or other substances on the surface lower it. A soap film has two surfaces, so the force on its edge is twice `gamma * L`.

## Common mistakes

- Forgetting that a film has two surfaces.
- Using a value for clean water when soap is present.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Soft matter](../soft_matter.md)
- **Also in:** [Fluid dynamics](../../../fluid_dynamics/fluid_dynamics.md)
- **Fields:** [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md), [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Related:** [Pressure inside a soap bubble](../bubble_pressure/bubble_pressure.md), [Height a liquid climbs in a narrow tube](../capillary_rise/capillary_rise.md)

## Sources

- <https://openstax.org/books/college-physics-2e/pages/11-8-cohesion-and-adhesion-in-liquids-surface-tension-and-capillary-action>: Surface tension as the force per length of a stretched liquid surface
<!-- END GENERATED: links -->
