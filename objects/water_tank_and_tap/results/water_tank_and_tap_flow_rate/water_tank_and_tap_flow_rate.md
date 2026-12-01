---
tags: [result, derived]
---

# Water tank and tap: ideal flow rate

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Q = A_j * sqrt(2 * g * h)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | volume flow rate | `m^3/s` |
| `A_j` | area of the stream where it's narrowest | `m^2` |
| `g` | strength of gravity | `m/s^2` |
| `h` | height of the surface above the opening | `m` |

- **Conditions:** `A_j > 0`; `g > 0`; `h >= 0`
- **Assumes:** wide, open tank; small opening with no pipe; surface barely moves; no friction; constant density; water is level and evenly fast at the narrowest point
- **Doesn't apply to:** long pipes; real taps without measured losses
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the ideal amount of water leaving the tank each second. Making the water four times as deep doubles the flow if the stream's area stays the same.

## Worked example

The stream's narrowest area is 0.00010 m², and the surface is 1.0 m above the opening. With `g = 9.81 m/s²`, the flow rate is `0.00010 × √(2 × 9.81 × 1.0) ≈ 0.00044 m³/s`, or about 0.44 litres per second (made-up values).

## When it works

It gives the flow at one moment, for an ideal opening with no pipe. Real taps let less through because of friction and their shape.

## Common mistakes

- Using the opening's area when the stream becomes narrower.
- Using the same flow rate as the tank empties.
- Using it for a long pipe without allowing for friction.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Water tank and tap](../../water_tank_and_tap.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Builds on:** [Volume flow rate](../../../../physics/fluid_dynamics/fluid_flow/volume_flow_rate/volume_flow_rate.md), [Torricelli's law](../../../../physics/fluid_dynamics/fluid_flow/torricelli_law/torricelli_law.md)
- **Situations:** [Water tank and tap: Open, with friction ignored](../../situations/water_tank_and_tap_flowing.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-5-fluid-dynamics>: Volume flow rate from area and average speed
- <https://openstax.org/books/university-physics-volume-1/pages/14-6-bernoullis-equation>: Bernoulli's equation
<!-- END GENERATED: links -->
