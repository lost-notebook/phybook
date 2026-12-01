---
tags: [rule, definition]
---

# Rotor figure of merit

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
FM = P_i / P_s
```

| Symbol | Meaning | Unit |
|---|---|---|
| `FM` | figure of merit | none |
| `P_i` | ideal hover power for the same thrust, air density and rotor disk area | `W` |
| `P_s` | measured rotor shaft power | `W` |

- **Conditions:** `P_i > 0`; `P_s > 0`
- **Assumes:** steady hover away from the ground; both powers are for the same thrust, air density and rotor disk area
- **Doesn't apply to:** forward flight
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This compares a hovering rotor with an ideal one. A higher value means it wastes less shaft power. **It doesn't include motor or battery losses.**

## Worked example

A rotor ideally needs 98 W, but its shaft uses 150 W (made-up values). Its figure of merit is `98 / 150 ≈ 0.65`.

## When it works

Compare rotors carrying similar loads, because the value changes with thrust. Don't use it in forward flight.

## Common mistakes

- Using battery power as shaft power.
- Using it in forward flight.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotor momentum theory](../rotor_momentum_theory.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Related:** [Ideal hover power](../ideal_hover_power/ideal_hover_power.md), [Propeller efficiency](../../propellers/propeller_efficiency/propeller_efficiency.md), [Drone: ideal hover power](../../../../objects/drone/results/drone_hover_power/drone_hover_power.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../../../objects/drone/situations/drone_hovering.md)
- **Objects:** [Drone with four propellers](../../../../objects/drone/drone.md)

## Sources

- <https://rotorcraft.arc.nasa.gov/ndarc/media/Files/reportsAndPapers/NDARC-NASA-TP-2009-215402.pdf>: The figure of merit for a hovering rotor
<!-- END GENERATED: links -->
