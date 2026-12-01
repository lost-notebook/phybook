---
tags: [rule, derived]
---

# Banked turn without friction

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
tan(theta) = v**2 / (g * r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `theta` | bank angle | `rad` |
| `v` | speed | `m/s` |
| `g` | strength of gravity | `m/s^2` |
| `r` | radius of the turn | `m` |

- **Conditions:** `g > 0`; `r > 0`; `theta >= 0`; `theta < pi/2`
- **Assumes:** steady speed in a horizontal circle; no sideways friction is needed; no forces from the air
- **Doesn't apply to:** speeds that need sideways friction; designing real roads
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

On a banked road, part of the normal force points toward the centre of the turn. At this one speed, the car needs **no sideways friction**.

## Worked example

At 20 m/s around a turn with a 100 m radius, where `g = 9.81 m/s²`, `tan θ = 20² / (9.81 × 100) ≈ 0.41`, so the angle is about 22° (made-up values).

## When it works

At a higher speed, friction must act down the bank. At a lower speed, it must act up the bank. Don't use this to design real roads.

## Common mistakes

- Using `N = W cos θ`. The car is turning, so the normal force is larger.
- Thinking this is the highest possible speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Vehicle dynamics](../vehicle_dynamics.md)
- **Fields:** [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Weight](../../forces/weight/weight.md), [Balanced forces](../../statics/force_equilibrium/force_equilibrium.md), [Centripetal force](../../dynamics/centripetal_force/centripetal_force.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-3-centripetal-force>: An ideally banked curve
<!-- END GENERATED: links -->
