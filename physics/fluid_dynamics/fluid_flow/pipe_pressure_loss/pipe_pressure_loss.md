---
tags: [rule, experimental]
---

# Pressure loss in a pipe (Darcy–Weisbach)

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
dp = f_D * (L / D) * rho * v**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dp` | pressure lost to friction | `Pa` |
| `f_D` | Darcy friction factor | none |
| `L` | pipe length | `m` |
| `D` | inside diameter of the pipe | `m` |
| `rho` | fluid density | `kg/m^3` |
| `v` | average speed | `m/s` |

- **Conditions:** `f_D >= 0`; `L >= 0`; `D > 0`; `rho > 0`
- **Assumes:** steady flow that keeps the same pattern along a full, round pipe; constant density; f_D matches the flow and pipe roughness
- **Doesn't apply to:** bends, valves and other fittings; the start of a pipe
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Friction makes fluid lose pressure as it flows through a pipe. This works for smooth or turbulent flow if you use the right friction factor. In a round pipe with smooth flow, `f_D = 64 / Re`. For turbulent flow, it also depends on the pipe's roughness, so use test data or a suitable chart.

## Worked example

Water (1000 kg/m³) flows at 1.0 m/s through a pipe 10 m long and 0.020 m across, with `f_D = 0.030` (made-up values). It loses `0.030 × (10 / 0.020) × 1000 × 1.0² / 2 = 7500 Pa`.

## When it works

Use it for straight parts of a full pipe, away from the entrance. Bends, valves and taps cause extra losses. Include changes in height separately.

## Common mistakes

- Using a **Fanning** friction factor. It's four times smaller than the Darcy factor.
- Leaving out losses from bends and valves.
- Treating this as the total pressure change when the pipe also goes up or down.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fluid flow](../fluid_flow.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Related:** [Reynolds number for a pipe](../../turbulence/reynolds_number/reynolds_number.md), [Poiseuille's law](../../viscosity/poiseuille_flow/poiseuille_flow.md), [Bernoulli's equation](../bernoulli_equation/bernoulli_equation.md)
- **Situations:** [Water tank and tap: Open, with friction ignored](../../../../objects/water_tank_and_tap/situations/water_tank_and_tap_flowing.md)
- **Objects:** [Water tank and tap](../../../../objects/water_tank_and_tap/water_tank_and_tap.md)

## Sources

- <https://web.mit.edu/snively/www/2_006%20Coursenotes.pdf>: Equations 9.140–9.143: pressure drop, the Darcy friction factor and how it differs from the Fanning factor
<!-- END GENERATED: links -->
