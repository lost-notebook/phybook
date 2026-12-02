---
tags: [rule, law]
---

# Pressure inside a soap bubble

<!-- BEGIN GENERATED: facts -->
**Law**

```text
P = 4 * gamma / r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | pressure inside the bubble above the outside pressure | `Pa` |
| `gamma` | surface tension of the film | `N/m` |
| `r` | radius of the bubble | `m` |

- **Conditions:** `gamma > 0`; `r > 0`
- **Assumes:** round bubble with a thin film, which has two surfaces; bubble not moving
- **Doesn't apply to:** drops of liquid; gas bubbles inside a liquid
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Surface tension squeezes a bubble, so the air inside is at a **higher pressure** than outside. **Smaller bubbles have higher pressure.** So if two bubbles are joined, the small one empties into the large one.

## Worked example

A made-up soap bubble with a surface tension of `0.037 N/m` has a radius of `0.020 m`. The extra pressure inside is `P = 4 × 0.037 / 0.020 = 7.4 Pa`.

## When it works

It is for a bubble whose thin film has two surfaces, such as a soap bubble in air. A drop of liquid or a gas bubble inside a liquid has only one surface, so this formula doesn't apply to it. A rule for that case is missing from the library.

## Common mistakes

- Using it for a gas bubble in a liquid or for a drop, which have one surface.
- Using the diameter instead of the radius.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Soft matter](../soft_matter.md)
- **Also in:** [Fluid dynamics](../../../fluid_dynamics/fluid_dynamics.md)
- **Fields:** [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md), [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Related:** [Surface tension](../surface_tension/surface_tension.md)

## Sources

- <https://openstax.org/books/college-physics-2e/pages/11-8-cohesion-and-adhesion-in-liquids-surface-tension-and-capillary-action>: Pressure inside a round bubble with a two-surface film
<!-- END GENERATED: links -->
