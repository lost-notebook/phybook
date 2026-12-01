---
tags: [rule, experimental]
---

# Power-law creep

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
rate = A_c * sigma**n_c * exp(-Q / (R * T))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `rate` | steady creep strain rate | `1/s` |
| `A_c` | measured constant; its units depend on n_c | `varies` |
| `sigma` | stress | `Pa` |
| `n_c` | measured stress exponent | none |
| `Q` | measured activation energy | `J/mol` |
| `R` | gas constant | `J/(mol*K)` |
| `T` | absolute temperature | `K` |

- **Conditions:** `A_c > 0`; `sigma > 0`; `Q > 0`; `R > 0`; `T > 0`
- **Assumes:** steady creep; one creep process dominates; constants match the material, grain size and conditions
- **Doesn't apply to:** creep just after loading or near failure
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Under constant stress, hot materials can **slowly keep stretching**, even below their yield strength. This is called creep. It speeds up with stress and temperature, and matters in hot engine parts.

## Worked example

If `n_c = 5.0`, doubling the stress makes creep `2^5.0 = 32` times faster at the same temperature (made-up value).

## When it works

Use it only for steady creep in the tested range of stress and temperature. Creep just after loading and near failure follows different patterns.

## Common mistakes

- Using Celsius instead of kelvin.
- Using `A_c` with different units.
- Using it outside the tested range.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Creep](../creep.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md)
- **Related:** [Diffusion and temperature](../../diffusion/diffusion_temperature/diffusion_temperature.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20020038217/downloads/20020038217.pdf>: Power-law creep, its stress exponent and activation energy
<!-- END GENERATED: links -->
