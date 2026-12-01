---
tags: [rule, experimental]
---

# Rolling resistance

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
F_rr = C_rr * N
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_rr` | size of the rolling resistance | `N` |
| `C_rr` | measured rolling resistance coefficient | none |
| `N` | normal force on the wheel | `N` |

- **Conditions:** `C_rr >= 0`; `N >= 0`
- **Assumes:** steady rolling; C_rr matches the tyre, surface, pressure and speed
- **Doesn't apply to:** sliding wheels
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Rolling resistance slows a wheel even when it doesn't slip. For tyres, most of it comes from the tyre repeatedly bending as it turns. NASA says it's usually about 1–3% of the tyre load on a surface like a highway.

## Worked example

Car tyres carry 12 000 N in total, with `C_rr = 0.010` (made-up values). The rolling resistance is `0.010 × 12000 = 120 N`.

## When it works

Use a value measured for similar conditions. Low tyre pressure, soft ground and high speed can increase it. It isn't the friction that lets a tyre grip the road.

## Common mistakes

- Using a sliding friction coefficient instead.
- Using a road value on sand or grass.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Friction](../friction.md)
- **Fields:** [Tribology](../../../../fields/field_tribology.md), [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Related:** [Rolling without slipping](../../rotational_motion/rolling_without_slipping/rolling_without_slipping.md), [Kinetic friction](../kinetic_friction/kinetic_friction.md), [Force needed at a steady speed](../../vehicle_dynamics/road_load/road_load.md)
- **Situations:** [Car: Driving at a steady speed](../../../../objects/car/situations/car_steady_speed.md)
- **Objects:** [Car](../../../../objects/car/car.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20250003470/downloads/Mobility%20Test%20Best%20Practices%20-%20STRIVES%20July2025.pdf>: What affects rolling resistance, and its typical size compared with tyre load
<!-- END GENERATED: links -->
