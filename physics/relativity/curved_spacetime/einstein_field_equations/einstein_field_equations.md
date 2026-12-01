---
tags: [rule, law]
---

# Einstein field equations

<!-- BEGIN GENERATED: facts -->
**Law**

```text
G_ab = (8 * pi * G / c_0**4) * T_ab for every pair of spacetime directions a, b
```

| Symbol | Meaning | Unit |
|---|---|---|
| `G_ab` | component of Einstein's curvature tensor | `1/m^2` |
| `G` | gravitational constant | `N*m^2/kg^2` |
| `c_0` | speed of light in empty space | `m/s` |
| `T_ab` | matching component of energy and momentum | `J/m^3` |

- **Conditions:** `G > 0`; `c_0 > 0`
- **Assumes:** classical general relativity; no cosmological constant; both tensors use the same basis and sign rules; all space and time coordinates are measured in metres
- **Doesn't apply to:** quantum gravity; models that need a cosmological constant
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Energy and momentum affect the **curvature of spacetime**, which affects how things move. These equations link every part of the curvature and energy tensors. The Lean version treats their components as given numbers. **It doesn't calculate curvature from a spacetime metric.**

## Worked example

In empty space, all parts of `T_ab` are zero, so `G_ab` is zero. Spacetime can still be curved, such as around a planet.

## When it works

Use it for classical gravity. Add a cosmological constant when needed. Sources use different signs and units, so check them.

## Common mistakes

- Thinking empty space must be flat.
- Mixing sign rules from different sources.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Curved spacetime](../curved_spacetime.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md), [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Schwarzschild radius](../../black_holes/schwarzschild_radius/schwarzschild_radius.md)

## Sources

- <https://ocw.mit.edu/courses/8-033-introduction-to-relativity-and-spacetime-physics-fall-2024/mit8_033_f24_lec18.pdf>: The Einstein field equation, with the speed of light included
<!-- END GENERATED: links -->
