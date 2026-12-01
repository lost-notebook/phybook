---
tags: [rule, definition]
---

# Normal stress

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
sigma = F / A
```

| Symbol | Meaning | Unit |
|---|---|---|
| `sigma` | normal stress, positive when pulled | `Pa` |
| `F` | force at right angles to the area | `N` |
| `A` | cross-sectional area | `m^2` |

- **Conditions:** `A > 0`
- **Assumes:** force is spread evenly over the area
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Stress is the force on each square metre inside a material. It lets you compare parts of different sizes.

## Worked example

1000 N pulls on a 0.00010 m² rod (made-up values). Its stress is `1000 / 0.00010 = 1.0 × 10⁷ Pa`.

## When it works

Use it away from places where the load is applied, and away from holes and sharp corners, where stress can be much higher.

## Common mistakes

- Ignoring higher stress around holes and corners.
- Using mm² without converting to m².

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Stress](../stress.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Used to derive:** [Stretch of a rod](../../elasticity/rod_extension/rod_extension.md)
- **Related:** [Pressure](../../../fluid_dynamics/pressure/fluid_pressure/fluid_pressure.md), [Tension in a blood vessel wall (Laplace)](../../../biophysics/blood_flow/vessel_wall_tension/vessel_wall_tension.md), [Von Mises stress](../von_mises_stress/von_mises_stress.md)
- **Situations:** [Human arm holding a weight: Holding a weight still](../../../../objects/human_arm/situations/human_arm_holding.md)
- **Objects:** [Human arm holding a weight](../../../../objects/human_arm/human_arm.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-3-stress-strain-and-elastic-modulus>: Stress, strain and elastic moduli
<!-- END GENERATED: links -->
