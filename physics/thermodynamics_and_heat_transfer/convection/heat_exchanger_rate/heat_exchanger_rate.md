---
tags: [rule, experimental]
---

# Heat exchanger

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
q = U * A * dT_lm
```

| Symbol | Meaning | Unit |
|---|---|---|
| `q` | heat flow between the fluids | `W` |
| `U` | measured overall heat transfer coefficient | `W/(m^2*K)` |
| `A` | area used to find U | `m^2` |
| `dT_lm` | log-mean temperature difference | `K` |

- **Conditions:** `U > 0`; `A > 0`
- **Assumes:** steady flow; constant U and specific heats; fluids flow in the same or exactly opposite directions; no heat is lost to the surroundings
- **Doesn't apply to:** crossed flows without a correction factor
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A heat exchanger moves heat from one fluid to another without mixing them. `U` includes the resistance of both fluids and the wall between them.

## Worked example

An exchanger has `U = 500 W/(m²·K)`, an area of 2.0 m² and a log-mean difference of 29 K (made-up values). It transfers `500 × 2.0 × 29 = 29 000 W`.

## When it works

Use the same area that was used to find `U`. Exchangers with crossed flows usually need a correction factor. Dirt and scale lower `U` over time.

## Common mistakes

- Using `U` with a different area.
- Using a clean exchanger's `U` for one that's dirty.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Convection](../convection.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Related:** [Log-mean temperature difference](../log_mean_temperature/log_mean_temperature.md), [Thermal resistances in series](../../conduction/series_thermal_resistance/series_thermal_resistance.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node131.html>: Heat flow in a heat exchanger, using the log-mean temperature difference
- <https://ntrs.nasa.gov/api/citations/19700018268/downloads/19700018268.pdf>: The rate formula with a flow correction factor, which is 1 for opposite-direction flow, and matching U to its area (page 10, PDF page 14)
<!-- END GENERATED: links -->
