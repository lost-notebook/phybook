---
tags: [rule, derived]
---

# Strength of gravity from a sphere

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
g = G * M / r**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `g` | strength of gravity | `m/s^2` |
| `G` | gravitational constant | `N*m^2/kg^2` |
| `M` | mass of the planet | `kg` |
| `r` | distance from the planet's centre | `m` |

- **Conditions:** `G > 0`; `M > 0`; `r > 0`
- **Assumes:** at or above the planet's surface; the planet's mass is spread evenly around its centre; spin and other planets have no effect
- **Doesn't apply to:** inside the planet
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the strength of gravity around a planet. It depends on the **planet's** mass and how far you are from its centre, not on the falling object's mass.

## Worked example

For the Earth, `G ≈ 6.67 × 10⁻¹¹ N·m²/kg²`, `M ≈ 5.97 × 10²⁴ kg` and `r ≈ 6.37 × 10⁶ m`. These give `g ≈ 9.81 m/s²` at the surface.

## When it works

Use it at or above the surface of a round planet. The Earth's spin, shape and local rocks make small differences to the value you measure. It doesn't work inside a planet.

## Common mistakes

- Using height above the ground instead of distance from the centre.
- Thinking heavier objects fall faster because of this formula.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gravity](../gravity.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Weight](../../forces/weight/weight.md), [Newton's law of gravitation](../universal_gravitation/universal_gravitation.md)
- **Related:** [Extra gravity from a flat slab of rock (Bouguer correction)](../../../earth_and_environmental_physics/gravity_and_isostasy/bouguer_slab_gravity/bouguer_slab_gravity.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/13-1-newtons-law-of-universal-gravitation>: Finding the strength of gravity from the law of gravitation
- <https://openstax.org/books/university-physics-volume-1/pages/13-2-gravitation-near-earths-surface>: Gravity near the Earth's surface, and the effect of its spin
<!-- END GENERATED: links -->
