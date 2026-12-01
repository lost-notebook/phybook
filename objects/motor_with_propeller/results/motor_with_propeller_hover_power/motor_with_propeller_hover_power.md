---
tags: [result, derived]
---

# Motor with propeller: ideal hover power

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P = W * sqrt(W / (2 * rho * A))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | ideal power given to the air | `W` |
| `W` | weight of everything being lifted | `N` |
| `rho` | air density | `kg/m^3` |
| `A` | propeller disk area | `m^2` |

- **Conditions:** `W > 0`; `rho > 0`; `A > 0`
- **Assumes:** steady hover in still air, away from the ground; ideal uniform airflow without swirl or losses; constant air density; weight and thrust are the only vertical forces; no airflow force on the body
- **Doesn't apply to:** battery power; climbing; descending; close to the ground
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the lowest power an ideal propeller needs to hold the unit up. More weight needs more power, while a larger propeller or denser air needs less.

## Worked example

The unit and its load weigh 11.8 N. The propeller's disk area is 0.0707 m², and the air density is 1.2 kg/m³ (made-up values). The power is `11.8 × √(11.8 / (2 × 1.2 × 0.0707)) ≈ 98 W`.

## When it works

Use it as an ideal minimum while hovering away from the ground. It leaves out losses in the propeller, motor and electronics. If airflow pushes the body down, the propeller needs more thrust and power than this, even if its measured thrust already includes that push.

## Common mistakes

- Using this as battery power to estimate flight time.
- Using it near the ground, or while climbing or descending.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Motor with propeller](../../motor_with_propeller.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Motor with propeller: hover condition](../motor_with_propeller_hover_condition/motor_with_propeller_hover_condition.md), [Ideal hover power](../../../../physics/fluid_dynamics/rotor_momentum_theory/ideal_hover_power/ideal_hover_power.md)
- **Related:** [Weight](../../../../physics/classical_mechanics/forces/weight/weight.md), [Propeller disk area](../../../../physics/fluid_dynamics/propellers/propeller_disk_area/propeller_disk_area.md)
- **Situations:** [Motor with propeller: Hovering away from the ground](../../situations/motor_with_propeller_hovering.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Ideal power as thrust times the air speed at the disk, and that real power is usually about 15% higher
- <https://ntrs.nasa.gov/api/citations/19790009640/downloads/19790009640.pdf>: Equation 2.9 on page 38, which gives the air speed
<!-- END GENERATED: links -->
