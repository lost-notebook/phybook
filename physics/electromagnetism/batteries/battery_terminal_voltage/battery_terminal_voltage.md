---
tags: [rule, experimental]
---

# Battery voltage under load

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
V = emf - i * r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V` | voltage across the battery's terminals | `V` |
| `emf` | battery voltage with no current flowing | `V` |
| `i` | current supplied by the battery | `A` |
| `r` | measured internal resistance | `ohm` |

- **Conditions:** `emf > 0`; `i >= 0`; `r >= 0`
- **Assumes:** battery is supplying current; emf and r match its charge level, temperature and age; the battery has settled after any change in current
- **Doesn't apply to:** charging, unless the sign of i is changed; sudden changes in current; unsafe currents
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A battery has some resistance inside it, so **its voltage drops when it supplies current**. That's why lights may dim when a motor starts.

## Worked example

A 12.0 V battery has an internal resistance of 0.10 Ω and supplies 10 A (made-up values). Its voltage drops to `12.0 − 10 × 0.10 = 11.0 V`.

## When it works

This is a simple model. Both values can change as the battery drains, warms up or ages, and after a sudden change in current. Never exceed the battery's current limit. **Short-circuiting a battery can cause a fire.**

## Common mistakes

- Using a battery's no-load voltage when it's supplying a lot of current.
- Using the model to find a safe short-circuit current.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Batteries](../batteries.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Used in results:** [Motor with propeller: full-power thrust](../../../../objects/motor_with_propeller/results/motor_with_propeller_full_power_thrust/motor_with_propeller_full_power_thrust.md)
- **Related:** [Ohm's law](../../circuits/ohms_law/ohms_law.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md), [Battery-powered LED light: On](../../../../objects/led_light/situations/led_light_on.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md), [Battery-powered LED light](../../../../objects/led_light/led_light.md), [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/10-1-electromotive-force>: Battery voltage and internal resistance
<!-- END GENERATED: links -->
