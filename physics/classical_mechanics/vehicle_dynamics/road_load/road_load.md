---
tags: [rule, derived]
---

# Force needed at a steady speed

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F = F_d + F_rr + W_par
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | driving force needed | `N` |
| `F_d` | size of the air drag | `N` |
| `F_rr` | size of the rolling resistance | `N` |
| `W_par` | part of the weight acting down the road, negative when driving downhill | `N` |

- **Conditions:** `F_d >= 0`; `F_rr >= 0`
- **Assumes:** steady speed in a straight line; no other resistance
- **Doesn't apply to:** speeding up or slowing down
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

At a steady speed, the driving force balances air drag, rolling resistance and the part of the weight acting down the road. Going downhill can make the total negative, so the vehicle needs to brake.

## Worked example

A car has 300 N of air drag, 120 N of rolling resistance and 500 N of weight acting down the road (made-up values). It needs `300 + 120 + 500 = 920 N`.

## When it works

Use it at a steady speed. To speed up, the car needs an extra force equal to mass times acceleration, plus more to make its wheels and engine spin faster.

## Common mistakes

- Adding the car's full weight instead of just the part along the road.
- Forgetting that downhill makes `W_par` negative.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Vehicle dynamics](../vehicle_dynamics.md)
- **Fields:** [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Balanced forces](../../statics/force_equilibrium/force_equilibrium.md)
- **Related:** [Air drag](../../../fluid_dynamics/drag/air_drag/air_drag.md), [Rolling resistance](../../friction/rolling_resistance/rolling_resistance.md), [Weight on a slope](../../forces/weight_on_slope/weight_on_slope.md), [Power from a moving force](../../energy/mechanical_power/mechanical_power.md)
- **Situations:** [Car: Driving at a steady speed](../../../../objects/car/situations/car_steady_speed.md)
- **Objects:** [Car](../../../../objects/car/car.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-3-newtons-second-law>: Balancing forces when there is no acceleration
<!-- END GENERATED: links -->
