---
tags: [result, derived]
---

# Football: distance to slow down

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
x = (2 * B / rho) * log(v_0 / v)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x` | distance through the air | `m` |
| `B` | ballistic coefficient | `kg/m^2` |
| `rho` | air density | `kg/m^3` |
| `v_0` | starting speed | `m/s` |
| `v` | final speed | `m/s` |

- **Conditions:** `B > 0`; `rho > 0`; `v_0 >= v`; `v > 0`
- **Assumes:** drag is the only force along a straight path; constant ballistic coefficient and air density; still air
- **Doesn't apply to:** a full curved path
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This estimates how far the ball travels while drag slows it to a chosen speed. Here, `log` means the natural logarithm (ln).

## Worked example

With `B = 45` kg/m² and an air density of 1.2 kg/m³, slowing from 25 to 20 m/s takes `(2 × 45 / 1.2) × ln(25 / 20) ≈ 17` m (made-up values).

## When it works

Use it only for a short, nearly straight part of the flight. Gravity also changes the ball's speed and direction.

## Common mistakes

- Using base-10 logarithms.
- Using it for the whole kick.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Football](../../football.md)
- **Fields:** [Ballistics](../../../../fields/field_ballistics.md)
- **Builds on:** [Speed lost to drag over distance](../../../../physics/classical_mechanics/ballistics/drag_speed_loss/drag_speed_loss.md)
- **Situations:** [Football: Spinning through the air](../../situations/football_in_flight.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/drag-equation/>: The drag equation
<!-- END GENERATED: links -->
