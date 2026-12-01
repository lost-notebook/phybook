---
tags: [rule, derived]
---

# Stretch of a rod

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
dL = F * L_0 / (A * E)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dL` | change in length | `m` |
| `F` | pulling force | `N` |
| `L_0` | original length | `m` |
| `A` | cross-sectional area | `m^2` |
| `E` | Young's modulus | `Pa` |

- **Conditions:** `L_0 > 0`; `A > 0`; `E > 0`
- **Assumes:** straight rod with the same area and force all along it; small strains, within the elastic range; uniform material with the same properties in every direction
- **Doesn't apply to:** yielding or buckling
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A longer rod stretches more, while a thicker or stiffer one stretches less.

## Worked example

A 2.0 m steel rod with an area of 0.00010 m² is pulled with 1000 N, and `E = 2.0 × 10¹¹ Pa`. It stretches by `1000 × 2.0 / (0.00010 × 2.0 × 10¹¹) = 0.00010 m` (made-up values).

## When it works

Use a negative force when a short rod is squashed. Check long, thin rods for buckling. Temperature changes add another change in length.

## Common mistakes

- Using it after the rod has yielded.
- Ignoring buckling when a long rod is squashed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Elasticity](../elasticity.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Builds on:** [Normal stress](../../stress/normal_stress/normal_stress.md), [Normal strain](../../strain/normal_strain/normal_strain.md), [Hooke's law for materials](../youngs_modulus/youngs_modulus.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-3-stress-strain-and-elastic-modulus>: Stress, strain and elastic moduli
<!-- END GENERATED: links -->
