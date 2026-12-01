---
tags: [situation]
---

# Car: Steady cornering

<!-- BEGIN GENERATED: links -->
**Object:** [Car](../car.md)

**Conditions:** flat, level road; constant speed and radius; air drag and rolling resistance ignored; tyres don't slide

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| weight | down | [Weight](../../../physics/classical_mechanics/forces/weight/weight.md) | – |
| push from the road | up | [Balanced forces](../../../physics/classical_mechanics/statics/force_equilibrium/force_equilibrium.md) | – |
| sideways friction from the road | toward the centre of the turn | [Centripetal force](../../../physics/classical_mechanics/dynamics/centripetal_force/centripetal_force.md) | – |

**Other rules:** [Flat-road cornering limit](../../../physics/classical_mechanics/vehicle_dynamics/cornering_limit/cornering_limit.md), [Rollover limit on a flat turn](../../../physics/classical_mechanics/vehicle_dynamics/rollover_limit/rollover_limit.md), [Maximum static friction](../../../physics/classical_mechanics/friction/static_friction_limit/static_friction_limit.md), [Newton's second law](../../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Centripetal acceleration](../../../physics/classical_mechanics/motion/centripetal_acceleration/centripetal_acceleration.md)
<!-- END GENERATED: links -->

Friction pulls the car toward the centre of the turn. **There's no separate centripetal force**: friction provides it. Nothing pushes the car outward when you look from the road.

The cornering limit is a speed, but the rollover limit is a sideways acceleration. Turn the rollover limit into a speed with `v = √(a_y r)`, then compare them. The car reaches the lower **speed** first, but a real vehicle can lose control below either limit.
