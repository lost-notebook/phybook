---
tags: [rule, law]
---

# Extra gravity from a flat slab of rock (Bouguer correction)

<!-- BEGIN GENERATED: facts -->
**Law**

```text
dg_B = 2 * pi * G * rho * h
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dg_B` | extra gravitational acceleration from the slab | `m/s^2` |
| `G` | gravitational constant | `m^3/(kg*s^2)` |
| `rho` | average density of the rock | `kg/m^3` |
| `h` | thickness of the slab, such as height above sea level | `m` |

- **Conditions:** `G > 0`; `rho > 0`; `h >= 0`
- **Assumes:** flat slab of rock that is the same everywhere; slab extends far in every direction; flat ground
- **Doesn't apply to:** rugged ground without a terrain correction
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Standing on high ground, there is extra rock beneath you, and it pulls on you a little more. Treating that rock as a **wide, flat slab** gives this simple correction. Geophysicists subtract it from gravity measurements to find hidden differences in density underground.

## Worked example

A made-up survey point is 1000 m above sea level on rock with a density of 2670 kg/m³. The extra gravity is `dg_B = 2π × 6.674 × 10⁻¹¹ × 2670 × 1000 = 1.1 × 10⁻³ m/s²`.

## When it works

It comes from adding up Newton's law of gravity over a slab that goes on forever, which is done with calculus. Near mountains and valleys, the ground isn't flat, so a further terrain correction is needed.

## Common mistakes

- Using it near steep mountains without a terrain correction.
- Using the wrong density for the rock.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gravity and isostasy](../gravity_and_isostasy.md)
- **Fields:** [Geophysics](../../../../fields/field_geophysics.md)
- **Related:** [Newton's law of gravitation](../../../classical_mechanics/gravity/universal_gravitation/universal_gravitation.md), [Strength of gravity from a sphere](../../../classical_mechanics/gravity/surface_gravity/surface_gravity.md)

## Sources

- <https://ocw.mit.edu/courses/12-201-essentials-of-geophysics-fall-2004/ch2.pdf>: Gravity of an infinite horizontal slab, used for the Bouguer correction
<!-- END GENERATED: links -->
