---
tags: [rule, derived]
---

# Bearing friction (Petrov)

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
tau_b = 2 * pi * mu * r**3 * b * omega / c
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau_b` | friction torque | `N*m` |
| `mu` | dynamic viscosity of the oil | `Pa*s` |
| `r` | shaft radius | `m` |
| `b` | bearing width | `m` |
| `omega` | angular speed | `rad/s` |
| `c` | gap between the shaft and bearing, measured outward from the shaft | `m` |

- **Conditions:** `mu > 0`; `r > 0`; `b > 0`; `c > 0`
- **Assumes:** lightly loaded shaft that stays centred; gap much smaller than the shaft radius; smooth flow with constant viscosity; gap full of oil, which doesn't slip at the surfaces
- **Doesn't apply to:** heavily loaded bearings; turbulent flow
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A shaft turning in oil shears the oil around it. Because the gap is so thin, Lean treats it as **two flat surfaces**, then works out the friction force and its torque.

## Worked example

A 0.010 m radius shaft turns at 300 rad/s in a 0.020 m wide bearing. The oil's viscosity is 0.030 Pa·s, and the gap is 0.000020 m. The torque is `2π × 0.030 × 0.010³ × 0.020 × 300 / 0.000020 ≈ 0.057 N·m` (made-up values).

## When it works

Use it for a lightly loaded bearing. A heavy load pushes the shaft off-centre and changes the friction. Oil also gets thinner as it warms up.

## Common mistakes

- Using the difference in diameters as `c`. The gap on each side is half of that.
- Using cold-oil viscosity when the bearing is warm.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Wear and lubrication](../wear_and_lubrication.md)
- **Fields:** [Tribology](../../../../fields/field_tribology.md), [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Builds on:** [Speed of a point on a spinning object](../../../classical_mechanics/rotational_motion/tangential_speed/tangential_speed.md), [Newton's law of viscosity](../../../fluid_dynamics/viscosity/newton_viscosity/newton_viscosity.md), [Torque](../../../classical_mechanics/rotational_motion/torque/torque.md)
- **Related:** [Lubrication film parameter](../film_parameter/film_parameter.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19910021217/downloads/19910021217.pdf>: Equations 6-1 to 6-3: Petrov's equation and its assumptions
<!-- END GENERATED: links -->
