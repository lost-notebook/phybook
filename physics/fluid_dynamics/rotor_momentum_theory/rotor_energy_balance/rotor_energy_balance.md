---
tags: [rule, law]
---

# Rotor energy balance

<!-- BEGIN GENERATED: facts -->
**Law**

```text
T * v_i = m_dot * w**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | thrust | `N` |
| `v_i` | air speed through the rotor disk | `m/s` |
| `m_dot` | mass of air passing through the rotor each second | `kg/s` |
| `w` | air speed far below the rotor | `m/s` |

- **Conditions:** `T > 0`; `v_i > 0`; `m_dot > 0`; `w > 0`
- **Assumes:** steady hover in still air; ideal uniform airflow without swirl; constant air density; away from the ground; no friction or other energy losses
- **Doesn't apply to:** climbing; descending; forward flight; close to the ground; real rotors with losses
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In the ideal model, all the power the rotor gives the air becomes kinetic energy in the wake. The left side is the power given to the air, and the right side is the kinetic energy it gains each second.

## Worked example

A rotor makes 11.8 N of thrust, with air passing through it at 8.33 m/s. The power is `11.8 × 8.33 ≈ 98 W`. With 0.707 kg/s of air reaching 16.7 m/s, the other side is `0.707 × 16.7² / 2 ≈ 98 W`. The two sides match, allowing for rounding (made-up values).

## When it works

Use it only for ideal hover. Real rotors also lose energy to blade drag, swirl and uneven airflow, so they need more power.

## Common mistakes

- Treating this as the power drawn from the battery.
- Using the same air speed on both sides. `v_i` is at the rotor, and `w` is far below it.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotor momentum theory](../rotor_momentum_theory.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Used to derive:** [Far wake speed in hover](../far_wake_speed/far_wake_speed.md)
- **Related:** [Rotor momentum balance](../rotor_momentum_balance/rotor_momentum_balance.md), [Ideal rotor power](../rotor_disk_power/rotor_disk_power.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Ideal power, thrust and the air speed at the disk. In hover, with no incoming air speed, these give this energy balance
<!-- END GENERATED: links -->
