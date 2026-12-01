---
tags: [result, derived]
---

# Drone: ideal hover power

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P = W * sqrt(W / (8 * rho * A))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | total ideal power given to the air | `W` |
| `W` | total weight | `N` |
| `rho` | air density | `kg/m^3` |
| `A` | disk area of one propeller | `m^2` |

- **Conditions:** `W > 0`; `rho > 0`; `A > 0`
- **Assumes:** steady, level hover; four equal thrusts; weight and propeller thrust are the only vertical forces; airflow force on the body can be ignored; still air away from the ground; propellers don't affect each other; ideal uniform airflow without losses
- **Doesn't apply to:** battery power or flight time; moving flight; hovering near the ground
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This adds the ideal power of all four propellers. It's the lowest power in this model. **Real battery power is much higher.**

## Worked example

A 12 N drone has four propellers, each with a disk area of 0.020 m², in air with a density of 1.2 kg/m³. Its ideal power is `12 × √(12 / (8 × 1.2 × 0.020)) ≈ 95 W` (made-up values).

## When it works

Use the disk area of **one** propeller. Don't use this alone to estimate flight time: losses, electronics and wind all need extra power.

## Common mistakes

- Using the total disk area for `A`. The formula already includes all four propellers.
- Treating it as battery power.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Drone with four propellers](../../drone.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Drone: thrust from each propeller](../drone_rotor_thrust/drone_rotor_thrust.md), [Ideal hover power](../../../../physics/fluid_dynamics/rotor_momentum_theory/ideal_hover_power/ideal_hover_power.md)
- **Related:** [Rotor figure of merit](../../../../physics/fluid_dynamics/rotor_momentum_theory/figure_of_merit/figure_of_merit.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../situations/drone_hovering.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Ideal propeller power and why real power is higher
- <https://ntrs.nasa.gov/api/citations/19790009640/downloads/19790009640.pdf>: Equation 2.9 on page 38: hover thrust from momentum theory
<!-- END GENERATED: links -->
