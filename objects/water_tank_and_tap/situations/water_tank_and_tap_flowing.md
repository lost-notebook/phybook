---
tags: [situation]
---

# Water tank and tap: Open, with friction ignored

<!-- BEGIN GENERATED: links -->
**Object:** [Water tank and tap](../water_tank_and_tap.md)

**Conditions:** wide, open tank; small opening; water leaves into the surrounding air; surface barely moves; friction small enough to ignore

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| pressure from the water | outward at the opening | [Pressure with depth](../../../physics/fluid_dynamics/pressure/hydrostatic_pressure/hydrostatic_pressure.md) | [Bernoulli's equation](../../../physics/fluid_dynamics/fluid_flow/bernoulli_equation/bernoulli_equation.md) |

**Other rules:** [Torricelli's law](../../../physics/fluid_dynamics/fluid_flow/torricelli_law/torricelli_law.md), [Volume flow rate](../../../physics/fluid_dynamics/fluid_flow/volume_flow_rate/volume_flow_rate.md), [Continuity equation](../../../physics/fluid_dynamics/fluid_flow/continuity_equation/continuity_equation.md), [Reynolds number for a pipe](../../../physics/fluid_dynamics/turbulence/reynolds_number/reynolds_number.md), [Pressure loss in a pipe (Darcy–Weisbach)](../../../physics/fluid_dynamics/fluid_flow/pipe_pressure_loss/pipe_pressure_loss.md)

**Results:** [Water tank and tap: ideal flow rate](../results/water_tank_and_tap_flow_rate/water_tank_and_tap_flow_rate.md)

**Missing rules:** pressure loss in taps and other fittings
<!-- END GENERATED: links -->

Deeper water pushes harder, so it leaves faster. Just outside the opening, the stream is at the pressure of the surrounding air. **The pressure-with-depth rule is for still water**, so use it inside the tank, away from the opening, and not for the moving stream.

Bernoulli's equation already includes pressure and gravity, so don't add them again. The stream can become narrower just after the opening, so use its area there. As the water level falls, the flow slows down. If there's a pipe, its friction matters too, and the result on this page doesn't apply.
