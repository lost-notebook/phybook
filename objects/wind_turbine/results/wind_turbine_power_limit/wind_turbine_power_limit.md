---
tags: [result, derived]
---

# Wind turbine: ideal power limit

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P <= 8 * rho * A * v**3 / 27
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | power taken from the wind | `W` |
| `rho` | air density | `kg/m^3` |
| `A` | area swept by the blades | `m^2` |
| `v` | wind speed | `m/s` |

- **Conditions:** `rho > 0`; `A > 0`; `v >= 0`
- **Assumes:** ideal open turbine facing steady, uniform wind; all the Betz limit assumptions apply
- **Doesn't apply to:** expected electrical output
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This combines the wind's power and Betz limit. It gives an **upper limit**, not expected electrical output.

## Worked example

For 8.0 m/s wind, a 100 m² area and air with a density of 1.2 kg/m³, the limit is `8 × 1.2 × 100 × 8.0³ / 27 ≈ 18 200 W` (made-up values).

## When it works

Real electrical output is lower and depends on the turbine and its speed. Changing wind needs a range of speeds, not just the average.

## Common mistakes

- Treating the limit as a turbine's rated output.
- Using it above the turbine's operating speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Wind turbine](../../wind_turbine.md)
- **Fields:** [Environmental Physics](../../../../fields/field_environmental_physics.md)
- **Builds on:** [Power carried by wind](../../../../physics/earth_and_environmental_physics/renewable_energy/wind_power/wind_power.md), [Betz limit](../../../../physics/earth_and_environmental_physics/renewable_energy/betz_limit/betz_limit.md)
- **Situations:** [Wind turbine: Running in steady wind](../../situations/wind_turbine_running.md)

## Sources

- <https://ocw.mit.edu/courses/2-60j-fundamentals-of-advanced-energy-conversion-spring-2020/68aba3c8ecd226970e77565ae4ba3a03_MIT2_60s20_lec22.pdf>: The power coefficient and Betz limit used in this result (slide 15)
<!-- END GENERATED: links -->
