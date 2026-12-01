---
tags: [rule, derived]
---

# Cooling rate of rising saturated air

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Gam_m = (g / c_p) * (1 + L * q_s / (R_d * T)) / (1 + gam)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Gam_m` | temperature drop for each metre of height | `K/m` |
| `g` | gravitational acceleration | `m/s^2` |
| `c_p` | specific heat of air at constant pressure | `J/(kg*K)` |
| `L` | latent heat of vaporisation | `J/kg` |
| `q_s` | water vapour mixing ratio when saturated | none |
| `R_d` | specific gas constant of air | `J/(kg*K)` |
| `T` | absolute temperature | `K` |
| `gam` | L / c_p times the change in q_s per kelvin at constant pressure | none |

- **Conditions:** `g > 0`; `c_p > 0`; `L > 0`; `q_s >= 0`; `R_d > 0`; `T > 0`; `gam >= 0`
- **Assumes:** air stays saturated as it rises; pressure balances gravity; no mixing or other heat exchange; saturation moist static energy stays constant; changes in heat capacity and latent heat are ignored; water vapour is a small part of the air
- **Doesn't apply to:** unsaturated air; air that mixes with its surroundings; freezing or melting water
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As saturated air rises, water condenses and **releases heat**. This usually makes it cool more slowly than dry air. Lean starts with two equations in the NASA report. One keeps saturation moist static energy, `c_p T + gz + Lq_s`, constant. The other shows how `q_s` changes with height, with pressure balancing gravity. Here, `dT_dz` and `dq_dz` mean how temperature and `q_s` change with height.

## Worked example

With `g = 9.8 m/s²`, `c_p = 1004.5 J/(kg·K)`, `L = 2.47 × 10⁶ J/kg`, `q_s = 0.0095`, `R_d = 287 J/(kg·K)`, `T = 285.65 K` and `gam = 1.34`, the rate is `(9.8 / 1004.5) × (1 + 2.47 × 10⁶ × 0.0095 / (287 × 285.65)) / (1 + 1.34) ≈ 0.0054 K/m`, or about 5.4 K/km (made-up `q_s`).

## When it works

The rate changes with temperature and pressure, so work it out again at each height. Ice, rain leaving the air and mixing can change it.

## Common mistakes

- Using one value at every height.
- Using Celsius instead of kelvin.
- Using it before the air is saturated.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Atmosphere](../atmosphere.md)
- **Fields:** [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Related:** [Cooling of rising dry air](../dry_lapse_rate/dry_lapse_rate.md), [Vapour pressure and temperature (Clausius–Clapeyron)](../../weather/clausius_clapeyron/clausius_clapeyron.md), [Latent heat](../../../thermodynamics_and_heat_transfer/phase_changes/latent_heat/latent_heat.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19910001204/downloads/19910001204.pdf>: The moist adiabatic lapse rate and its derivation, equations 2.1 to 2.5
<!-- END GENERATED: links -->
