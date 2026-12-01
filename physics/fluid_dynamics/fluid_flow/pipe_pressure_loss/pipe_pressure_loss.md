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

## Sources

- <https://ocw.mit.edu/courses/1-060-engineering-mechanics-ii-spring-2006/263989bf831663cb402904a68e7d2868_lecture14.pdf>: Friction loss when conditions are the same along the pipe, how height is included, and how the friction factor depends on flow and roughness (Lecture 14, pages 1–3)
- <https://ocw.mit.edu/courses/1-060-engineering-mechanics-ii-spring-2006/6b93ddf752f1d39439e7e3460b094b82_lecture15.pdf>: The Darcy friction factor 64/Re for smooth flow (Lecture 15, page 6)
- <https://ocw.mit.edu/courses/1-060-engineering-mechanics-ii-spring-2006/3a800660e36bf54f7920afabc2cdd229_lecture16.pdf>: The Darcy–Weisbach formula as head loss (multiply by rho*g for pressure), the friction chart and extra losses (Lecture 16, pages 1–4 and 6–8)
- <https://ntrs.nasa.gov/api/citations/19720017818/downloads/19720017818.pdf>: The Fanning friction factor is one-fourth of the Darcy factor (page 34, PDF page 36)
<!-- END GENERATED: links -->
