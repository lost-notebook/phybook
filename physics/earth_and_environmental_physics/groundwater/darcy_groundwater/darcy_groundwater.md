---
tags: [rule, experimental]
---

# Darcy's law for groundwater

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
Q = K * A * dh / L
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | volume flow rate | `m^3/s` |
| `K` | measured hydraulic conductivity | `m/s` |
| `A` | whole area, including solid material | `m^2` |
| `dh` | drop in water level (hydraulic head) | `m` |
| `L` | distance along the flow | `m` |

- **Conditions:** `K > 0`; `A > 0`; `L > 0`
- **Assumes:** slow, smooth and steady flow; all the spaces are filled with water; uniform material and one direction of flow
- **Doesn't apply to:** fast flow or large cracks; ground that isn't full of water; water safety decisions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Water moves through soil or rock from higher to lower **hydraulic head**, which includes pressure and height. It flows easily through clean gravel, but slowly through clay.

## Worked example

With `K = 0.00010 m/s`, `A = 10 m²`, and a head drop of 1.0 m over 50 m, the flow is `0.00010 × 10 × 1.0 / 50 = 2.0 × 10⁻⁵ m³/s` (made-up values).

## When it works

`Q/A` uses the whole area, so water in the spaces moves faster than this. Use another model for fast flow, large cracks or ground that isn't full of water. Don't use this alone to decide whether water is clean or safe.

## Common mistakes

- Using pressure alone when height changes.
- Treating `Q/A` as the actual water speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Groundwater](../groundwater.md)
- **Also in:** [Fluid dynamics](../../../fluid_dynamics/fluid_dynamics.md)
- **Fields:** [Environmental Physics](../../../../fields/field_environmental_physics.md), [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Related:** [Volume flow rate](../../../fluid_dynamics/fluid_flow/volume_flow_rate/volume_flow_rate.md), [Fourier's law for a flat wall](../../../thermodynamics_and_heat_transfer/conduction/fourier_conduction/fourier_conduction.md)

## Sources

- <https://web.mit.edu/1.63/www/Lec-notes/chap6_porous/6-1darcy-Emp.pdf>: Darcy's experiments and law
<!-- END GENERATED: links -->
