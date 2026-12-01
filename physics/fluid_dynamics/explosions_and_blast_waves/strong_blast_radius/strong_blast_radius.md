---
tags: [rule, law]
---

# Radius of a strong blast wave (Sedov–Taylor)

<!-- BEGIN GENERATED: facts -->
**Law**

```text
R = S * (E * t**2 / rho_0)**(1/5)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R` | blast wave radius | `m` |
| `S` | number for the gas, from the full solution | none |
| `E` | energy released | `J` |
| `t` | time since the release | `s` |
| `rho_0` | gas density before the blast wave arrives | `kg/m^3` |

- **Conditions:** `S > 0`; `E > 0`; `t > 0`; `rho_0 > 0`
- **Assumes:** energy is released suddenly at one point; shock is very strong, so outside pressure is small enough to ignore; surrounding gas is the same everywhere; energy stays the same; the surrounding gas swept up has much more mass than the material thrown out
- **Doesn't apply to:** weak blast waves; safety decisions; times when significant energy is lost as light
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This shows how a very strong, round blast wave slows as it spreads. It's useful for studying **supernova remnants**. Ten times the energy makes the radius only about 1.6 times larger at the same time.

## Worked example

For a supernova remnant with `S = 1.0`, `E = 1.0 × 10⁴⁴ J`, `t = 3.2 × 10¹⁰ s` and `ρ₀ = 2.0 × 10⁻²¹ kg/m³`, the radius is about 1.4 × 10¹⁷ m (made-up values).

## When it works

It works only for part of a blast. It isn't valid before enough gas has been swept up, after the shock weakens, or once significant energy is lost as light. `S` depends on the gas's heat capacity ratio. **Don't use it to choose a safe distance.**

## Common mistakes

- Using it for weak blast waves.
- Assuming `S` is the same for every gas.
- Using it for a supernova before it has swept up enough gas.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Explosions and blast waves](../explosions_and_blast_waves.md)
- **Also in:** [Astrophysics and cosmology](../../../astrophysics_and_cosmology/astrophysics_and_cosmology.md)
- **Fields:** [Explosion Physics](../../../../fields/field_explosion_physics.md), [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Pressure jump across a normal shock](../normal_shock_pressure/normal_shock_pressure.md), [Scaled distance for blast safety](../blast_scaled_distance/blast_scaled_distance.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20130011523/downloads/20130011523.pdf>: Strong point explosions and how blast radius grows (equation 11)
<!-- END GENERATED: links -->
