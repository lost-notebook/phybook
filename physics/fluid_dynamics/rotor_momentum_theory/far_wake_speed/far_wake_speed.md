---
tags: [rule, derived]
---

# Far wake speed in hover

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
w = 2 * v_i
```

| Symbol | Meaning | Unit |
|---|---|---|
| `w` | air speed far below the rotor | `m/s` |
| `v_i` | air speed through the rotor disk | `m/s` |

- **Conditions:** `v_i > 0`
- **Assumes:** steady hover in still air; ideal uniform airflow without swirl; constant air density; away from the ground; no energy losses
- **Doesn't apply to:** climbing; descending; forward flight; close to the ground
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As air moves down from an ideal hovering rotor, it speeds up. Far below, it's moving **twice as fast** as it was at the rotor. This follows from balancing both its momentum and its energy.

## Worked example

If air passes through the rotor at 8.33 m/s (made-up value), its speed far below is `2 × 8.33 ≈ 16.7 m/s`.

## When it works

Use it for an ideal rotor hovering away from the ground, with more than zero thrust. Real wakes mix with the air around them, so they don't keep this speed forever.

## Common mistakes

- Using it near the ground.
- Assuming the air moves at this speed just below the rotor.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotor momentum theory](../rotor_momentum_theory.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [Rotor momentum balance](../rotor_momentum_balance/rotor_momentum_balance.md), [Rotor energy balance](../rotor_energy_balance/rotor_energy_balance.md)
- **Used to derive:** [Ideal hover thrust](../hover_thrust/hover_thrust.md)
- **Situations:** [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md)
- **Objects:** [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: The speed at the disk is the average of the speeds far before and after it. In hover, the first speed is zero
<!-- END GENERATED: links -->
