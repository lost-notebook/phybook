---
tags: [rule, derived]
---

# Poiseuille's law

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Q = pi * dp * R**4 / (8 * mu * L)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | volume flow rate | `m^3/s` |
| `dp` | pressure lost along the pipe | `Pa` |
| `R` | inside radius of the pipe | `m` |
| `mu` | dynamic viscosity | `Pa*s` |
| `L` | pipe length | `m` |

- **Conditions:** `R > 0`; `mu > 0`; `L > 0`
- **Assumes:** steady, smooth flow; long, straight, round, level pipe; constant density and viscosity; flow isn't affected by the ends of the pipe; fluid doesn't slip at the wall
- **Doesn't apply to:** turbulent flow; short pipes; fluids whose viscosity depends on how fast they're sheared
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This links flow rate to pressure in a pipe with smooth flow. The radius matters a lot: halving it cuts the flow **16 times** if nothing else changes.

Lean starts with the standard speed pattern for this flow: fastest in the middle and zero at the wall. It then uses an integral to add up the flow through thin rings. **The speed pattern is an assumption, not something this proof works out.**

## Worked example

A pipe is 1.0 m long with a 0.0010 m radius. The fluid has a viscosity of 0.0010 Pa·s, and it loses 100 Pa of pressure. Its flow rate is `π × 100 × 0.0010⁴ / (8 × 0.0010 × 1.0) ≈ 3.9 × 10⁻⁸ m³/s` (made-up values).

## When it works

Use it for smooth flow in a long, round pipe. Don't use it for turbulent flow or near a pipe's entrance. If the pipe slopes, include the effect of gravity on pressure.

## Common mistakes

- Using the diameter instead of the radius.
- Using it without checking the Reynolds number.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Viscosity](../viscosity.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md), [Biomechanics](../../../../fields/field_biomechanics.md)
- **Related:** [Newton's law of viscosity](../newton_viscosity/newton_viscosity.md), [Reynolds number for a pipe](../../turbulence/reynolds_number/reynolds_number.md), [Volume flow rate](../../fluid_flow/volume_flow_rate/volume_flow_rate.md), [Tension in a blood vessel wall (Laplace)](../../../biophysics/blood_flow/vessel_wall_tension/vessel_wall_tension.md), [Pressure loss in a pipe (Darcy–Weisbach)](../../fluid_flow/pipe_pressure_loss/pipe_pressure_loss.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-7-viscosity-and-turbulence>: Poiseuille's law and its conditions
- <https://ocw.mit.edu/courses/1-060-engineering-mechanics-ii-spring-2006/6b93ddf752f1d39439e7e3460b094b82_lecture15.pdf>: The smooth-flow speed pattern with no slip at the wall, its average speed and the friction factor 64/Re (Lecture 15, pages 5–6)
<!-- END GENERATED: links -->
