---
tags: [rule, definition]
---

# Potential temperature

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
theta = T * (p_0 / p)**kap
```

| Symbol | Meaning | Unit |
|---|---|---|
| `theta` | potential temperature | `K` |
| `T` | actual absolute temperature | `K` |
| `p_0` | reference pressure, usually 100 000 Pa | `Pa` |
| `p` | actual pressure | `Pa` |
| `kap` | specific gas constant divided by c_p, about 0.286 for dry air | none |

- **Conditions:** `T > 0`; `p_0 > 0`; `p > 0`
- **Assumes:** dry ideal gas with constant specific heats
- **Doesn't apply to:** air where water is condensing
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the temperature dry air would have if its pressure changed to a reference value without heat transfer. It lets you compare air at different heights. Rising dry air keeps the same value if it doesn't mix or exchange heat.

## Worked example

Air at 270 K and 70 000 Pa has a potential temperature of `270 × (100000 / 70000)^0.286 ≈ 299 K` (made-up values).

## When it works

Use it for dry or unsaturated air. Condensation changes it. For moist air, scientists often use another version.

## Common mistakes

- Using Celsius instead of kelvin.
- Expecting it to stay the same when water condenses.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Atmosphere](../atmosphere.md)
- **Fields:** [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md)
- **Related:** [Cooling of rising dry air](../dry_lapse_rate/dry_lapse_rate.md), [Ideal gas with no heat transfer](../../../thermodynamics_and_heat_transfer/gases/adiabatic_process/adiabatic_process.md)
- **Situations:** [Rain cloud: Forming in rising air](../../../../objects/rain_cloud/situations/rain_cloud_forming.md)
- **Objects:** [Rain cloud](../../../../objects/rain_cloud/rain_cloud.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/3-6-adiabatic-processes-for-an-ideal-gas>: Changes in an ideal gas with no heat transfer
<!-- END GENERATED: links -->
