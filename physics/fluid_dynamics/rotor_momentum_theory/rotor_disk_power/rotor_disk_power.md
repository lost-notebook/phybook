---
tags: [rule, definition]
---

# Ideal rotor power

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
P = T * v_i
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | ideal power given to the air | `W` |
| `T` | thrust | `N` |
| `v_i` | air speed through the rotor disk | `m/s` |

- **Conditions:** `T > 0`; `v_i > 0`
- **Assumes:** steady hover in still air; ideal uniform airflow without swirl; constant air density; away from the ground; no energy losses
- **Doesn't apply to:** climbing; descending; forward flight; close to the ground; motor or battery power
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The ideal rotor pushes on air moving at speed `v_i`. The power it gives the air is the force multiplied by that speed.

## Worked example

A rotor makes 11.8 N of thrust with 8.33 m/s of air passing through it (made-up values). The ideal power is `11.8 × 8.33 ≈ 98 W`.

## When it works

It gives the ideal power in hover. Real power is higher because of losses in the rotor, motor and electronics.

## Common mistakes

- Using the speed far below the rotor.
- Treating ideal power as motor or battery power.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotor momentum theory](../rotor_momentum_theory.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Used to derive:** [Ideal hover power](../ideal_hover_power/ideal_hover_power.md)
- **Related:** [Rotor energy balance](../rotor_energy_balance/rotor_energy_balance.md)
- **Situations:** [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md)
- **Objects:** [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Ideal power as thrust times the air speed at the disk
<!-- END GENERATED: links -->
