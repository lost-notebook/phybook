---
tags: [rule, derived]
---

# Pressure with depth

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
p = p_0 + rho * g * h
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p` | pressure at depth h | `Pa` |
| `p_0` | pressure at the top | `Pa` |
| `rho` | fluid density | `kg/m^3` |
| `g` | strength of gravity | `m/s^2` |
| `h` | depth below the top | `m` |

- **Conditions:** `rho > 0`; `g > 0`; `h >= 0`
- **Assumes:** still fluid; constant density; constant gravity
- **Doesn't apply to:** moving or accelerating fluids; large height differences in a gas
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Deeper fluid has to support the weight of the fluid above it, so pressure rises with depth. **The shape of the container doesn't matter.** Lean proves this by balancing the forces on a column of fluid.

## Worked example

Water has a density of 1000 kg/m³, and the pressure at its surface is 101 000 Pa. At a depth of 2.0 m, with `g = 9.81 m/s²`, the pressure is `101 000 + 1000 × 9.81 × 2.0 ≈ 121 000 Pa` (made-up values).

## When it works

Use it for a still liquid. For air, density changes with height, so use it only for small height differences. Moving or accelerating fluids need other rules.

## Common mistakes

- Leaving out the pressure at the top when you need absolute pressure.
- Using the length of a sloping pipe instead of its vertical depth.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Pressure](../pressure.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Builds on:** [Density](../mass_density/mass_density.md), [Weight](../../../classical_mechanics/forces/weight/weight.md), [Pressure](../fluid_pressure/fluid_pressure.md), [Newton's second law](../../../classical_mechanics/dynamics/newton_second_law/newton_second_law.md)
- **Used to derive:** [Depth of a mountain's root (Airy isostasy)](../../../earth_and_environmental_physics/gravity_and_isostasy/airy_isostatic_root/airy_isostatic_root.md), [Archimedes' principle](../../buoyancy/buoyant_force/buoyant_force.md)
- **Related:** [Height a liquid climbs in a narrow tube](../../../condensed_matter/soft_matter/capillary_rise/capillary_rise.md), [Air pressure with height (constant temperature)](../../../earth_and_environmental_physics/atmosphere/barometric_formula/barometric_formula.md), [Pascal's principle](../pascals_principle/pascals_principle.md)
- **Situations:** [Water tank and tap: Open, with friction ignored](../../../../objects/water_tank_and_tap/situations/water_tank_and_tap_flowing.md)
- **Objects:** [Water tank and tap](../../../../objects/water_tank_and_tap/water_tank_and_tap.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-1-fluids-density-and-pressure>: Pressure at a depth in a fluid with constant density
<!-- END GENERATED: links -->
