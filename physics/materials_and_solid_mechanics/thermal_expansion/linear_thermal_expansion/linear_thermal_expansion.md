---
tags: [rule, experimental]
---

# Thermal expansion

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
dL = alpha * L_0 * dT
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dL` | change in length | `m` |
| `alpha` | measured expansion coefficient | `1/K` |
| `L_0` | original length | `m` |
| `dT` | change in temperature | `K` |

- **Conditions:** `L_0 > 0`
- **Assumes:** free to expand; alpha stays almost constant over this temperature range
- **Doesn't apply to:** parts that can't expand freely
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Most materials get longer when heated. That's why bridges need expansion joints.

## Worked example

A 10 m steel beam with `α = 1.2 × 10⁻⁵` per kelvin warms by 30 K (made-up values). It grows by `1.2 × 10⁻⁵ × 10 × 30 = 0.0036 m`.

## When it works

Use a coefficient for the right temperature range. Some materials expand differently in different directions, and a few shrink when heated.

## Common mistakes

- Thinking a hole gets smaller when a uniform plate is heated evenly. It gets bigger, along with the plate.
- Using one coefficient over a very large temperature change.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Thermal expansion](../thermal_expansion.md)
- **Also in:** [Thermodynamics and heat transfer](../../../thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md), [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Used to derive:** [Thermal stress in a fixed bar](../thermal_stress/thermal_stress.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/1-3-thermal-expansion>: Linear thermal expansion
<!-- END GENERATED: links -->
