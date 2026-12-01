---
tags: [rule, derived]
---

# Speed lost to drag over distance

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v = v_0 * exp(-rho * x / (2 * B))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | speed after distance x | `m/s` |
| `v_0` | starting speed | `m/s` |
| `rho` | air density | `kg/m^3` |
| `x` | distance travelled through the air | `m` |
| `B` | ballistic coefficient | `kg/m^2` |

- **Conditions:** `v_0 > 0`; `rho > 0`; `x >= 0`; `B > 0`
- **Assumes:** drag is the only force along a straight path; constant C_d and air density; still air; no thrust
- **Doesn't apply to:** long curved paths; changing drag coefficients
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Drag removes the same **fraction** of speed over each equal distance. Lean uses `v dv/dx = −a_d`, which gives `dv/dx = −ρv/(2B)`, and calculus.

## Worked example

A ball with `B = 45` kg/m² starts at 25 m/s in air with a density of 1.2 kg/m³. After 20 m, its speed is `25 × e^(−1.2 × 20 / (2 × 45)) ≈ 19 m/s` (made-up values).

## When it works

Use it as a rough estimate for short, nearly straight flights. A full path also needs gravity, lift and wind, and a drag coefficient that may change with speed.

## Common mistakes

- Using it for a long curved path.
- Using ground distance when there's wind.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Ballistics](../ballistics.md)
- **Fields:** [Ballistics](../../../../fields/field_ballistics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Used in results:** [Football: distance to slow down](../../../../objects/football/results/football_slowing_distance/football_slowing_distance.md)
- **Related:** [Ballistic coefficient and drag](../drag_deceleration/drag_deceleration.md)
- **Situations:** [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md)
- **Objects:** [Football](../../../../objects/football/football.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/drag-equation/>: The drag equation
<!-- END GENERATED: links -->
