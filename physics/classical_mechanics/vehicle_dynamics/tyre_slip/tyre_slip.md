---
tags: [rule, definition]
---

# Tyre slip while braking

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
s = (v - R_e * omega) / v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `s` | braking slip ratio | none |
| `v` | vehicle speed | `m/s` |
| `R_e` | tyre radius measured while rolling freely | `m` |
| `omega` | angular speed of the wheel | `rad/s` |

- **Conditions:** `v > 0`; `R_e > 0`
- **Assumes:** braking in a straight line; vehicle is moving forward
- **Doesn't apply to:** speeding up; a stopped vehicle
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Slip ratio compares a wheel's speed with the vehicle's speed. It's 0 for a freely rolling wheel and 1 for a locked wheel. Tyres usually brake best with a **small amount of slip**, which is why anti-lock brakes work.

## Worked example

A car travels at 20 m/s, with `R_e = 0.30 m` and a wheel turning at 60 rad/s (made-up values). The slip is `(20 − 0.30 × 60) / 20 = 0.10`.

## When it works

Use it while braking. Slip while speeding up is often defined differently. At very low speeds, small errors can make a big difference.

## Common mistakes

- Using the tyre's size when not rolling instead of its free-rolling radius.
- Using the braking definition when the car is speeding up.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Vehicle dynamics](../vehicle_dynamics.md)
- **Fields:** [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md), [Tribology](../../../../fields/field_tribology.md)
- **Related:** [Rolling without slipping](../../rotational_motion/rolling_without_slipping/rolling_without_slipping.md)
- **Objects:** [Car](../../../../objects/car/car.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19810021574/downloads/19810021574.pdf>: Slip ratio, from wheel speed and the speed over the ground
<!-- END GENERATED: links -->
