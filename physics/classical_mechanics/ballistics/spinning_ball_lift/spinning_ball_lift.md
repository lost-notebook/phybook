---
tags: [rule, law]
---

# Ideal lift of a spinning ball

<!-- BEGIN GENERATED: facts -->
**Law**

```text
F_m = (4/3) * 4 * pi**2 * r**3 * n * rho * v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_m` | size of the ideal sideways force | `N` |
| `r` | ball radius | `m` |
| `n` | spin speed, in turns per second | `rev/s` |
| `rho` | air density | `kg/m^3` |
| `v` | speed relative to the air | `m/s` |

- **Conditions:** `r > 0`; `n >= 0`; `rho > 0`; `v >= 0`
- **Assumes:** ideal flow without viscosity; spin axis is at right angles to the airflow; smooth ball
- **Doesn't apply to:** accurate predictions for real balls
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A spinning ball pushes air to one side, so the air pushes the ball the other way. This **Magnus effect** makes balls curve. This is a starting point from an ideal flow model.

## Worked example

A 0.11 m radius ball spins at 5.0 turns per second and moves at 20 m/s through air with a density of 1.2 kg/m³. The ideal force is `(4/3) × 4 × π² × 0.11³ × 5.0 × 1.2 × 20 ≈ 8.4 N` (made-up values). A real ball's force is often **much smaller**.

## When it works

For accurate results, use a measured lift coefficient in the lift rule. Seams, roughness, speed and spin can change the force, or even **reverse its direction** for some balls.

## Common mistakes

- Using RPM or rad/s for `n`.
- Adding measured lift as well. They describe the same effect.
- Treating this ideal force as a measured value.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Ballistics](../ballistics.md)
- **Fields:** [Ballistics](../../../../fields/field_ballistics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Describes the same effect as:** [Lift](../../../fluid_dynamics/lift/lift_force/lift_force.md)
- **Situations:** [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md)
- **Objects:** [Football](../../../../objects/football/football.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/ideal-lift-of-a-spinning-ball/>: Ideal lift of a spinning ball and its simplifying assumptions
<!-- END GENERATED: links -->
