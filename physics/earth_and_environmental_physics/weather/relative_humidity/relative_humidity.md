---
tags: [rule, definition]
---

# Relative humidity

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
RH = e / e_s
```

| Symbol | Meaning | Unit |
|---|---|---|
| `RH` | relative humidity, where 1 is 100% | none |
| `e` | actual pressure of the water vapour | `Pa` |
| `e_s` | saturation vapour pressure at the same temperature | `Pa` |

- **Conditions:** `e >= 0`; `e_s > 0`
- **Assumes:** both pressures are over the same kind of surface and at the same temperature
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Relative humidity compares water vapour with the amount at saturation at that temperature. If the amount of vapour doesn't change, **cooling air raises its relative humidity**.

## Worked example

The vapour pressure is 1200 Pa, and saturation is 2340 Pa (made-up vapour pressure). The relative humidity is `1200 / 2340 ≈ 0.51`, or 51%.

## When it works

Below freezing, saturation over ice differs from saturation over liquid water. Say which one you use.

## Common mistakes

- Thinking air "holds" water like a sponge. Water vapour can exist without air.
- Comparing relative humidity at different temperatures as if it showed the amount of vapour.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Weather](../weather.md)
- **Fields:** [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md)
- **Related:** [Vapour pressure and temperature (Clausius–Clapeyron)](../clausius_clapeyron/clausius_clapeyron.md)
- **Situations:** [Rain cloud: Forming in rising air](../../../../objects/rain_cloud/situations/rain_cloud_forming.md)
- **Objects:** [Rain cloud](../../../../objects/rain_cloud/rain_cloud.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/1-5-phase-changes>: Vapour pressure, saturation and relative humidity
<!-- END GENERATED: links -->
