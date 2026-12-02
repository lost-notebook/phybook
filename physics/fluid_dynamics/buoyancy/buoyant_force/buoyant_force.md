---
tags: [rule, derived]
---

# Archimedes' principle

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F_b = rho * V * g
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_b` | upward buoyant force | `N` |
| `rho` | density of the fluid | `kg/m^3` |
| `V` | volume of fluid pushed aside | `m^3` |
| `g` | strength of gravity | `m/s^2` |

- **Conditions:** `rho > 0`; `V > 0`; `g > 0`
- **Assumes:** still fluid with constant density; constant gravity; fully submerged upright block, for this proof
- **Doesn't apply to:** objects sealed to the bottom
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A fluid pushes up on an object because the pressure is higher at the bottom than at the top. The upward force equals the **weight of the fluid pushed aside**.

The principle works for any shape. **This proof covers an upright block.**

## Worked example

An object pushes aside 0.0010 m³ of water with a density of 1000 kg/m³, where `g = 9.81 m/s²` (made-up values). The water pushes up with `1000 × 0.0010 × 9.81 ≈ 9.8 N`.

## When it works

For a floating object, use only the volume **below the surface**. If no fluid can get underneath the object, such as when it's sealed to the bottom, this formula doesn't apply.

## Common mistakes

- Using the object's density instead of the fluid's.
- Using the whole volume of a floating object.
- Adding separate pressure forces as well. Buoyancy already includes them.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Buoyancy](../buoyancy.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Builds on:** [Pressure with depth](../../pressure/hydrostatic_pressure/hydrostatic_pressure.md), [Pressure](../../pressure/fluid_pressure/fluid_pressure.md)
- **Related:** [Depth of a mountain's root (Airy isostasy)](../../../earth_and_environmental_physics/gravity_and_isostasy/airy_isostatic_root/airy_isostatic_root.md)
- **Situations:** [Rain cloud: Forming in rising air](../../../../objects/rain_cloud/situations/rain_cloud_forming.md)
- **Objects:** [Rain cloud](../../../../objects/rain_cloud/rain_cloud.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-4-archimedes-principle-and-buoyancy>: Archimedes' principle and why fluids push objects up
<!-- END GENERATED: links -->
