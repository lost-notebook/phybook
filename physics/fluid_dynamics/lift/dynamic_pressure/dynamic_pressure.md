---
tags: [rule, definition]
---

# Dynamic pressure

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
q = rho * v**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `q` | dynamic pressure | `Pa` |
| `rho` | air density | `kg/m^3` |
| `v` | speed relative to the air | `m/s` |

- **Conditions:** `rho > 0`
- **Assumes:** density and speed are for the undisturbed air ahead of the object
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Dynamic pressure combines air density and speed. It appears in the formulas for lift and drag. Doubling the speed makes it **four times** larger.

## Worked example

Air with a density of 1.2 kg/m³ flows past at 10 m/s (made-up values). Its dynamic pressure is `1.2 × 10² / 2 = 60 Pa`.

## When it works

You can use this definition at any speed. At high speeds, air is compressed, so the pressure rise when it stops no longer equals `q`.

## Common mistakes

- Using speed over the ground when there's wind.
- Mixing it up with the air's ordinary (static) pressure.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lift](../lift.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Related:** [Lift](../lift_force/lift_force.md)
- **Situations:** [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md)
- **Objects:** [Paper plane](../../../../objects/paper_plane/paper_plane.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/dynamic-pressure/>: Dynamic pressure from density and speed
<!-- END GENERATED: links -->
