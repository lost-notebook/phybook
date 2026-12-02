---
tags: [rule, experimental]
---

# Newton's law of viscosity

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
tau = mu * v / L
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau` | shear stress on the plates | `Pa` |
| `mu` | measured viscosity | `Pa*s` |
| `v` | speed of one plate past the other | `m/s` |
| `L` | gap between the plates | `m` |

- **Conditions:** `mu > 0`; `L > 0`
- **Assumes:** smooth flow between two parallel plates; fluid speed changes evenly across the gap; the fluid doesn't slip at the plates; viscosity doesn't depend on how fast the fluid is sheared
- **Doesn't apply to:** turbulent flow; fluids whose viscosity depends on how fast they're sheared
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Viscosity is a fluid's resistance to being sheared. Honey has a much higher viscosity than water. Shear stress is the sideways force on each square metre of a plate.

## Worked example

A fluid with a viscosity of 0.10 Pa·s fills a 0.0010 m gap, and one plate moves at 0.50 m/s (made-up values). The shear stress is `0.10 × 0.50 / 0.0010 = 50 Pa`.

## When it works

Use it for water, air and many oils when the flow is smooth. Paint, blood and ketchup can behave differently. Viscosity can change a lot with temperature.

## Common mistakes

- Using a viscosity measured at a different temperature.
- Mixing up dynamic viscosity (Pa·s) and kinematic viscosity (m²/s).

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Viscosity](../viscosity.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md), [Tribology](../../../../fields/field_tribology.md)
- **Used to derive:** [Bearing friction (Petrov)](../../../materials_and_solid_mechanics/wear_and_lubrication/petrov_bearing_torque/petrov_bearing_torque.md)
- **Related:** [Drag on a small, slow sphere (Stokes's law)](../../drag/stokes_law/stokes_law.md), [Reynolds number for a pipe](../../turbulence/reynolds_number/reynolds_number.md), [Poiseuille's law](../poiseuille_flow/poiseuille_flow.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-7-viscosity-and-turbulence>: Viscosity, from the force needed to move one plate past another
<!-- END GENERATED: links -->
