---
tags: [rule, derived]
---

# Radiation passing through a material

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
I = I_0 * exp(-mu * x)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | direct intensity after the material | `W/m^2` |
| `I_0` | starting intensity | `W/m^2` |
| `mu` | measured attenuation coefficient | `1/m` |
| `x` | thickness | `m` |

- **Conditions:** `I_0 >= 0`; `mu > 0`; `x >= 0`
- **Assumes:** narrow beam of X-rays or gamma rays with one energy; uniform material; scattered radiation isn't counted
- **Doesn't apply to:** designing safe shielding; beta or neutron radiation; scattered radiation
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Each thin layer removes a fixed **fraction** of the direct beam. Lean uses `dI/dx = −μI` and calculus.

## Worked example

With `μ = 50` per metre, a thickness of 0.020 m lets through `e^(−50 × 0.020) ≈ 0.37` of the direct beam (made-up value).

## When it works

Use a coefficient for the right material and energy. Real shielding must also include scattered radiation and all energies in the beam. **Only qualified experts should design shielding.** Beta and neutron radiation need different methods.

## Common mistakes

- Ignoring scattered radiation when planning protection.
- Using it without changes for beta or neutron radiation.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Radiation and matter](../radiation_and_matter.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Used to derive:** [Half-value layer](../half_value_layer/half_value_layer.md)
- **Related:** [Sound spreading with distance](../../../waves_and_acoustics/sound/spherical_spreading/spherical_spreading.md)

## Sources

- <https://nvlpubs.nist.gov/nistpubs/Legacy/NSRDS/nbsnsrds29.pdf>: X-ray and gamma-ray attenuation coefficients
<!-- END GENERATED: links -->
