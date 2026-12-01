---
tags: [rule, derived]
---

# Driving force from engine torque

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F = eta * G * tau_e / R
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | total driving force at the road | `N` |
| `eta` | drivetrain efficiency, from 0 to 1 | none |
| `G` | engine turns for each wheel turn | none |
| `tau_e` | engine torque | `N*m` |
| `R` | wheel radius | `m` |

- **Conditions:** `eta > 0`; `eta <= 1`; `G > 0`; `R > 0`
- **Assumes:** steady speed; no wheel slip; the efficiency covers all losses between the engine and wheels
- **Doesn't apply to:** slipping wheels; fast acceleration
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Lower gears have a higher ratio `G`, which increases wheel torque but reduces wheel speed. **Gears don't create power.** Lean proves this by comparing the power at the engine and the road.

## Worked example

An engine makes 100 N·m, with `G = 10`, an efficiency of 0.90 and a wheel radius of 0.30 m (made-up values). The force is `0.90 × 10 × 100 / 0.30 = 3000 N`.

## When it works

The tyres can't push harder than their grip allows. When the car speeds up, some torque also makes the wheels and engine spin faster, so less force reaches the road.

## Common mistakes

- Leaving out the final drive when finding `G`.
- Expecting a force larger than the tyres can grip.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Vehicle dynamics](../vehicle_dynamics.md)
- **Fields:** [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Rotational power](../../rotational_motion/rotational_power/rotational_power.md), [Rolling without slipping](../../rotational_motion/rolling_without_slipping/rolling_without_slipping.md), [Power from a moving force](../../energy/mechanical_power/mechanical_power.md)
- **Related:** [Maximum static friction](../../friction/static_friction_limit/static_friction_limit.md)
- **Objects:** [Car](../../../../objects/car/car.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-8-work-and-power-for-rotational-motion>: Power as torque times angular speed
- <https://openstax.org/books/university-physics-volume-1/pages/11-1-rolling-motion>: Rolling without slipping
<!-- END GENERATED: links -->
