---
tags: [result, derived]
---

# Rain cloud: height of the cloud base

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
h = (T_0 - T_b) / Gam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `h` | height from the starting point to the cloud base | `m` |
| `T_0` | starting air temperature | `K` |
| `T_b` | temperature when the rising air reaches saturation | `K` |
| `Gam` | temperature drop for each metre the air rises | `K/m` |

- **Conditions:** `T_0 >= T_b`; `T_b > 0`; `Gam > 0`
- **Assumes:** air stays unsaturated until it reaches the cloud base; constant dry lapse rate; no mixing or heat transfer
- **Doesn't apply to:** weather or flight forecasts; air above the cloud base
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This estimates where a cloud starts if you already know the temperature at its base.

## Worked example

Air starts at 298 K and reaches saturation at 288 K. With a lapse rate of 0.0098 K/m, the base is `(298 − 288) / 0.0098 ≈ 1020 m` above the starting point (made-up temperatures).

## When it works

Find the cloud-base temperature by allowing for the drop in **both** temperature and water vapour pressure. Mixing with nearby air can change the height.

## Common mistakes

- Using the dew point measured at the ground without allowing for how it changes as air rises.
- Using the dry lapse rate above the cloud base.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Rain cloud](../../rain_cloud.md)
- **Fields:** [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md)
- **Builds on:** [Cooling of rising dry air](../../../../physics/earth_and_environmental_physics/atmosphere/dry_lapse_rate/dry_lapse_rate.md)
- **Situations:** [Rain cloud: Forming in rising air](../../situations/rain_cloud_forming.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/3-6-adiabatic-processes-for-an-ideal-gas>: Cooling when a gas expands without heat transfer
<!-- END GENERATED: links -->
