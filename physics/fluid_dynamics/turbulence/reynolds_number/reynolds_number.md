---
tags: [rule, definition]
---

# Reynolds number for a pipe

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Re = rho * v * D / mu
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Re` | Reynolds number | none |
| `rho` | fluid density | `kg/m^3` |
| `v` | average speed | `m/s` |
| `D` | inside diameter of the pipe | `m` |
| `mu` | dynamic viscosity | `Pa*s` |

- **Conditions:** `rho > 0`; `D > 0`; `mu > 0`
- **Assumes:** full, round pipe; fluid whose viscosity doesn't depend on how fast it's sheared
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Reynolds number compares the effects of a fluid's motion with its viscosity. In a round pipe, flow is usually **smooth below about 2000**. Above that, it can become turbulent.

## Worked example

Water has a density of 1000 kg/m³ and a viscosity of 0.0010 Pa·s. It flows at 1.0 m/s through a 0.020 m pipe, so `Re = 1000 × 1.0 × 0.020 / 0.0010 = 20 000` (made-up values). This flow is probably turbulent.

## When it works

Use this version for full, round pipes. Other shapes use a different length, and the value where turbulence starts changes too. That value also depends on roughness and how steady the flow is.

## Common mistakes

- Using the radius instead of the diameter.
- Using the 2000 guideline for wings or other shapes.
- Using kinematic viscosity without removing the density.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Turbulence](../turbulence.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Related:** [Newton's law of viscosity](../../viscosity/newton_viscosity/newton_viscosity.md), [Pressure loss in a pipe (Darcy–Weisbach)](../../fluid_flow/pipe_pressure_loss/pipe_pressure_loss.md), [Poiseuille's law](../../viscosity/poiseuille_flow/poiseuille_flow.md)
- **Situations:** [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md), [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md), [Water tank and tap: Open, with friction ignored](../../../../objects/water_tank_and_tap/situations/water_tank_and_tap_flowing.md)
- **Objects:** [Football](../../../../objects/football/football.md), [Paper plane](../../../../objects/paper_plane/paper_plane.md), [Water tank and tap](../../../../objects/water_tank_and_tap/water_tank_and_tap.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-7-viscosity-and-turbulence>: Reynolds number, and when pipe flow is smooth or turbulent
- <https://www.grc.nasa.gov/www/k-12/airplane/reynolds.html>: Reynolds number as a comparison of inertial and viscous forces
<!-- END GENERATED: links -->
