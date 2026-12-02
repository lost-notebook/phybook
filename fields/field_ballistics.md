---
tags: [field]
---

# Ballistics

<!-- BEGIN GENERATED: links -->
**Priority:** medium · **Order:** 24 of 42

## Rules

### [Classical mechanics](../physics/classical_mechanics/classical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Ballistic coefficient and drag](../physics/classical_mechanics/ballistics/drag_deceleration/drag_deceleration.md) | `B = m / (C_d * A_b); a_d = rho * v**2 / (2 * B)` | Derived formula | Proved from its stated assumptions |
| [Coefficient of restitution](../physics/classical_mechanics/momentum/coefficient_of_restitution/coefficient_of_restitution.md) | `e = v_after / v_before` | Experimental formula | Stated, not proved |
| [Ideal lift of a spinning ball](../physics/classical_mechanics/ballistics/spinning_ball_lift/spinning_ball_lift.md) | `F_m = (4/3) * 4 * pi**2 * r**3 * n * rho * v` | Law | Stated, not proved |
| [Projectile range on level ground](../physics/classical_mechanics/motion/projectile_range/projectile_range.md) | `R = v_0**2 * sin(2 * theta) / g` | Derived formula | Proved from its stated assumptions |
| [Speed lost to drag over distance](../physics/classical_mechanics/ballistics/drag_speed_loss/drag_speed_loss.md) | `v = v_0 * exp(-rho * x / (2 * B))` | Derived formula | Proved from its stated assumptions |

### [Fluid dynamics](../physics/fluid_dynamics/fluid_dynamics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Air drag](../physics/fluid_dynamics/drag/air_drag/air_drag.md) | `F_d = C_d * rho * A_b * v**2 / 2` | Experimental formula | Stated, not proved |
| [Ideal rocket equation](../physics/fluid_dynamics/jet_and_rocket_propulsion/rocket_equation/rocket_equation.md) | `dv = v_eq * log(m_0 / m_1)` | Derived formula | Proved from its stated assumptions |
| [Mach number](../physics/fluid_dynamics/compressible_flow/mach_number/mach_number.md) | `Ma = v / c` | Definition | Stated, not proved |
| [Terminal speed](../physics/fluid_dynamics/drag/terminal_speed/terminal_speed.md) | `v_t = sqrt(2 * W / (C_d * rho * A_b))` | Derived formula | Proved from its stated assumptions |

## Objects

- [Ball](../objects/ball/ball.md)
- [Football](../objects/football/football.md)
<!-- END GENERATED: links -->
