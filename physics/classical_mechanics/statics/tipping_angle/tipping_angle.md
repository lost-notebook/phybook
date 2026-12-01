---
tags: [rule, derived]
---

# Angle where an object tips

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
tan(theta) = b / h
```

| Symbol | Meaning | Unit |
|---|---|---|
| `theta` | slope angle where it is about to tip | `rad` |
| `b` | distance along the slope from its centre of gravity to the lower edge | `m` |
| `h` | height of its centre of gravity above the slope | `m` |

- **Conditions:** `b > 0`; `h > 0`; `theta > 0`; `theta < pi/2`
- **Assumes:** rigid object at rest on a flat slope; it doesn't slide first; weight is the only force besides those from the slope
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An object tips when its weight acts past its lower edge. A wide base and a **low centre of gravity** make it more stable. At the tipping point, the slope pushes only on that lower edge.

## Worked example

With `b = 0.20 m` and `h = 0.40 m`, `tan θ = 0.20 / 0.40 = 0.50`, so it tips at about 27° (made-up values).

## When it works

Compare this with the angle where sliding starts. Whichever is smaller happens first. Wind, movement or a soft surface can make it tip sooner.

## Common mistakes

- Measuring `b` from the uphill edge.
- Forgetting that it may slide first.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Statics](../statics.md)
- **Fields:** [Statics](../../../../fields/field_statics.md), [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Weight on a slope](../../forces/weight_on_slope/weight_on_slope.md), [Balanced torques](../torque_equilibrium/torque_equilibrium.md)
- **Related:** [Angle where sliding starts](../../friction/sliding_angle/sliding_angle.md), [Rollover limit on a flat turn](../../vehicle_dynamics/rollover_limit/rollover_limit.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-1-conditions-for-static-equilibrium>: Balancing forces and torques
<!-- END GENERATED: links -->
