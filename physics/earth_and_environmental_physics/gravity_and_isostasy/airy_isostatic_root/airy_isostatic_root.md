---
tags: [rule, derived]
---

# Depth of a mountain's root (Airy isostasy)

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
H = rho_c * h / (rho_m - rho_c)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `H` | depth of the root below the normal base of the crust | `m` |
| `h` | height of the mountain | `m` |
| `rho_c` | density of the crust | `kg/m^3` |
| `rho_m` | density of the mantle | `kg/m^3` |

- **Conditions:** `rho_c > 0`; `rho_m > rho_c`; `h >= 0`
- **Assumes:** the crust has the same density everywhere; the mountain is held up by floating, not by the strength of the plates; the pressure is the same everywhere at a depth below the root; uniform gravity
- **Doesn't apply to:** features held up by plate stiffness; compensation by density differences instead of thickness
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Mountains **float** on the denser mantle, like icebergs in water. A high mountain needs a deep **root** of light crust pushing down into the mantle to hold it up. Because crust and mantle densities are fairly close, the root is several times deeper than the mountain is high.

## Worked example

A made-up mountain 3000 m high has crust of 2800 kg/m³ over mantle of 3300 kg/m³. Its root is `H = 2800 × 3000 / (3300 − 2800) = 1.7 × 10⁴ m` deep.

## When it works

Use it when a mountain floats freely. Some features are held up partly by the stiffness of the plate, or by differences in density instead of thickness, so the root is smaller.

## Common mistakes

- Using it for features held up by the stiffness of the plate.
- Swapping the crust and mantle densities.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gravity and isostasy](../gravity_and_isostasy.md)
- **Fields:** [Geophysics](../../../../fields/field_geophysics.md)
- **Builds on:** [Pressure with depth](../../../fluid_dynamics/pressure/hydrostatic_pressure/hydrostatic_pressure.md)
- **Related:** [Archimedes' principle](../../../fluid_dynamics/buoyancy/buoyant_force/buoyant_force.md)

## Sources

- <https://ocw.mit.edu/courses/12-201-essentials-of-geophysics-fall-2004/ch2.pdf>: Airy isostasy: root depth from equal pressure at the compensation depth
<!-- END GENERATED: links -->
