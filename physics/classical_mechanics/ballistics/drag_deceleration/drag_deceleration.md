---
tags: [rule, derived]
---

# Ballistic coefficient and drag

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
B = m / (C_d * A_b)
a_d = rho * v**2 / (2 * B)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `B` | ballistic coefficient | `kg/m^2` |
| `m` | mass | `kg` |
| `C_d` | drag coefficient | none |
| `A_b` | reference area used to measure C_d | `m^2` |
| `a_d` | size of the acceleration caused by drag | `m/s^2` |
| `rho` | air density | `kg/m^3` |
| `v` | speed relative to the air | `m/s` |

- **Conditions:** `m > 0`; `C_d > 0`; `A_b > 0`; `rho > 0`
- **Assumes:** C_d matches these conditions
- **Doesn't apply to:** conditions where C_d wasn't measured
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Drag slows an object with a high ballistic coefficient less. In this rule, the ballistic coefficient is mass divided by `C_d A_b`. Lean combines drag and Newton's second law.

## Worked example

A 0.43 kg ball has `C_d = 0.25` and an area of 0.038 m², so `B = 0.43 / (0.25 × 0.038) ≈ 45` kg/m². At 20 m/s in air with a density of 1.2 kg/m³, drag causes an acceleration of `1.2 × 20² / (2 × 45) ≈ 5.3 m/s²` (made-up values).

## When it works

Add gravity as a vector. The drag coefficient can change a lot with speed, especially near the speed of sound. Some sources define the ballistic coefficient differently.

## Common mistakes

- Using a value based on another definition.
- Treating drag as the only force during flight.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Ballistics](../ballistics.md)
- **Fields:** [Ballistics](../../../../fields/field_ballistics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Builds on:** [Air drag](../../../fluid_dynamics/drag/air_drag/air_drag.md), [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md)
- **Related:** [Mach number](../../../fluid_dynamics/compressible_flow/mach_number/mach_number.md), [Speed lost to drag over distance](../drag_speed_loss/drag_speed_loss.md)
- **Situations:** [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md)
- **Objects:** [Football](../../../../objects/football/football.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/drag-equation/>: The drag equation
- <https://openstax.org/books/university-physics-volume-1/pages/5-3-newtons-second-law>: Newton's second law
<!-- END GENERATED: links -->
