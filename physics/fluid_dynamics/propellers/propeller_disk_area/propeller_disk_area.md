---
tags: [rule, definition]
---

# Propeller disk area

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
A = pi * D**2 / 4
```

| Symbol | Meaning | Unit |
|---|---|---|
| `A` | area of the circle swept by the propeller | `m^2` |
| `D` | propeller diameter | `m` |

- **Conditions:** `D > 0`
- **Assumes:** the whole circle counts, including the hub
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the area of the whole circle the blades sweep as they spin. It isn't the much smaller area of the blades themselves.

## Worked example

A propeller is 0.30 m across (made-up value). Its disk area is `π × 0.30² / 4 ≈ 0.0707 m²`.

## When it works

Use it wherever a rotor formula needs the full disk area. Some detailed models leave out the hub, so check which area your formula uses.

## Common mistakes

- Using the radius in place of the diameter.
- Using blade area instead of disk area.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Propellers](../propellers.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Related:** [Ideal hover thrust](../../rotor_momentum_theory/hover_thrust/hover_thrust.md), [Propeller thrust](../propeller_thrust/propeller_thrust.md), [Motor with propeller: ideal hover power](../../../../objects/motor_with_propeller/results/motor_with_propeller_hover_power/motor_with_propeller_hover_power.md)
- **Situations:** [Motor with propeller: Hovering away from the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering.md)
- **Objects:** [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md), [Propeller](../../../../objects/propeller/propeller.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19790009640/downloads/19790009640.pdf>: Equation 2.9 on page 38 uses πR² as the disk area, which equals πD²/4
<!-- END GENERATED: links -->
