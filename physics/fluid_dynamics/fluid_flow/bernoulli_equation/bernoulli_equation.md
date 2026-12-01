---
tags: [rule, derived]
---

# Bernoulli's equation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
p_1 + rho * v_1**2 / 2 + rho * g * y_1 = p_2 + rho * v_2**2 / 2 + rho * g * y_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p_1` | pressure at point 1 | `Pa` |
| `rho` | fluid density | `kg/m^3` |
| `v_1` | speed at point 1 | `m/s` |
| `g` | strength of gravity | `m/s^2` |
| `y_1` | height of point 1 | `m` |
| `p_2` | pressure at point 2 | `Pa` |
| `v_2` | speed at point 2 | `m/s` |
| `y_2` | height of point 2 | `m` |

- **Conditions:** `rho > 0`; `g > 0`
- **Assumes:** steady flow along one streamline; constant density; no friction; no energy added or removed
- **Doesn't apply to:** flow across a pump, fan or propeller; significant friction; large changes in density
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is an energy balance for a moving fluid. Along a streamline, the fluid's pressure, speed and height can change, but this total stays the same. Lean proves it from the **work–energy theorem**, using the work done by pressure and gravity on a small volume of fluid.

## Worked example

Water (1000 kg/m³) flows through a level pipe, speeding up from 1.0 to 3.0 m/s (made-up values). Its pressure drops by `1000 × (3.0² − 1.0²) / 2 = 4000 Pa`.

## When it works

Use it along one streamline when friction is small and density hardly changes. Don't use it across a pump, fan or propeller, because they add or remove energy. Real pipes also lose pressure to friction.

## Common mistakes

- Saying faster fluid always has lower pressure, even when comparing separate flows.
- Using it across a propeller.
- Using one gauge pressure and one absolute pressure.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fluid flow](../fluid_flow.md)
- **Also in:** [Classical mechanics](../../../classical_mechanics/classical_mechanics.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Builds on:** [Density](../../pressure/mass_density/mass_density.md), [Work–energy theorem](../../../classical_mechanics/energy/work_energy_theorem/work_energy_theorem.md), [Work and potential energy](../../../classical_mechanics/energy/conservative_work/conservative_work.md), [Kinetic energy](../../../classical_mechanics/energy/kinetic_energy/kinetic_energy.md), [Gravitational energy near the Earth's surface](../../../classical_mechanics/energy/gravitational_potential_energy/gravitational_potential_energy.md)
- **Used to derive:** [Torricelli's law](../torricelli_law/torricelli_law.md)
- **Related:** [Pressure loss in a pipe (Darcy–Weisbach)](../pipe_pressure_loss/pipe_pressure_loss.md)
- **Situations:** [Water tank and tap: Open, with friction ignored](../../../../objects/water_tank_and_tap/situations/water_tank_and_tap_flowing.md)
- **Objects:** [Water tank and tap](../../../../objects/water_tank_and_tap/water_tank_and_tap.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-6-bernoullis-equation>: Bernoulli's equation, its limits and how it follows from work and energy
<!-- END GENERATED: links -->
