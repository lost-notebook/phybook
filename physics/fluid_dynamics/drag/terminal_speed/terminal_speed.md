---
tags: [rule, derived]
---

# Terminal speed

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_t = sqrt(2 * W / (C_d * rho * A_b))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_t` | terminal speed | `m/s` |
| `W` | size of the weight | `N` |
| `C_d` | measured drag coefficient | none |
| `rho` | air density | `kg/m^3` |
| `A_b` | reference area used to measure C_d | `m^2` |

- **Conditions:** `W > 0`; `C_d > 0`; `rho > 0`; `A_b > 0`
- **Assumes:** falling straight down at a steady speed; still air; buoyancy small enough to ignore; C_d is right for this speed
- **Doesn't apply to:** significant buoyancy; the start of a fall
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As an object falls faster, air drag grows until it balances the weight. The object then stops accelerating and falls at its **terminal speed**.

## Worked example

A ball weighs 1.0 N, with `C_d = 0.50` and an area of 0.0040 m². In air with a density of 1.2 kg/m³, its terminal speed is `√(2 × 1.0 / (0.50 × 1.2 × 0.0040)) ≈ 29 m/s` (made-up values).

## When it works

Use it for a long, straight fall. An object may hit the ground before getting close to this speed. For tiny or slow objects, or light ones such as balloons, drag or buoyancy may need different rules.

## Common mistakes

- Assuming the object starts falling at this speed.
- Thinking there are no forces at terminal speed. They balance.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Drag](../drag.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md), [Ballistics](../../../../fields/field_ballistics.md)
- **Builds on:** [Air drag](../air_drag/air_drag.md), [Newton's second law](../../../classical_mechanics/dynamics/newton_second_law/newton_second_law.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-4-drag-force-and-terminal-speed>: Terminal speed, when drag balances weight
<!-- END GENERATED: links -->
