---
tags: [rule, derived]
---

# Thermal stress in a fixed bar

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
sigma = -E * alpha * dT
```

| Symbol | Meaning | Unit |
|---|---|---|
| `sigma` | stress, negative when squashed | `Pa` |
| `E` | Young's modulus | `Pa` |
| `alpha` | expansion coefficient | `1/K` |
| `dT` | change in temperature | `K` |

- **Conditions:** `E > 0`
- **Assumes:** ends can't move; bar is free to expand sideways; starts without stress; small strains, within the elastic range; uniform material with the same properties in every direction
- **Doesn't apply to:** supports that move; yielding or buckling
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If a bar can't get longer when heated, it's **squashed** instead. If it can't get shorter when cooled, it's pulled. Lean uses the fact that its thermal expansion and elastic strain add up to zero.

## Worked example

A fixed steel bar with `E = 2.0 × 10¹¹ Pa` and `α = 1.2 × 10⁻⁵` per kelvin warms by 30 K (made-up values). Its stress has a size of `2.0 × 10¹¹ × 1.2 × 10⁻⁵ × 30 = 7.2 × 10⁷ Pa`, and it's squashed.

## When it works

Real supports often give way a little, which lowers the stress. A long, thin bar may buckle when heated.

## Common mistakes

- Forgetting the sign when it matters whether the bar is squashed or pulled.
- Using it for a bar that can expand freely.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Thermal expansion](../thermal_expansion.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md), [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Builds on:** [Thermal expansion](../linear_thermal_expansion/linear_thermal_expansion.md), [Normal strain](../../strain/normal_strain/normal_strain.md), [Hooke's law for materials](../../elasticity/youngs_modulus/youngs_modulus.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/1-3-thermal-expansion>: Thermal stress when expansion is prevented
<!-- END GENERATED: links -->
