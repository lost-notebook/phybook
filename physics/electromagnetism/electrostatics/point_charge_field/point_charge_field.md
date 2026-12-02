---
tags: [rule, derived]
---

# Electric field of a point charge

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E = k * Q / r**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E` | electric field, positive when it points away from the charge | `N/C` |
| `k` | Coulomb constant | `N*m^2/C^2` |
| `Q` | charge that makes the field | `C` |
| `r` | distance from the charge | `m` |

- **Conditions:** `k > 0`; `r > 0`
- **Assumes:** point charge at rest; in a vacuum, or approximately in air
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The field points away from a positive charge and towards a negative one. Doubling the distance makes it four times weaker.

## Worked example

At 0.10 m from a charge of +1.0 µC, the field is `8.99 × 10⁹ × 1.0 × 10⁻⁶ / 0.10² ≈ 9.0 × 10⁵ N/C` (made-up values).

## When it works

Use it for one point charge at rest. For several charges, add their fields, taking direction into account.

## Common mistakes

- Using the test charge instead of the charge that makes the field.
- Adding the sizes of fields that point in different directions.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electrostatics](../electrostatics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Builds on:** [Coulomb's law](../coulombs_law/coulombs_law.md), [Electric field](../electric_field/electric_field.md)
- **Related:** [Capacitance of an isolated sphere](../isolated_sphere_capacitance/isolated_sphere_capacitance.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/5-4-electric-field>: Electric field of a point charge
<!-- END GENERATED: links -->
