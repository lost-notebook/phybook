---
tags: [rule, derived]
---

# Half-value layer

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
x_h = log(2) / mu
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x_h` | thickness that halves the direct intensity | `m` |
| `mu` | measured attenuation coefficient | `1/m` |

- **Conditions:** `mu > 0`
- **Assumes:** narrow beam of X-rays or gamma rays with one energy; scattered radiation isn't counted
- **Doesn't apply to:** designing safe shielding
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This thickness halves the direct beam. Two layers leave one quarter, not zero. Here, `log` means the natural logarithm (ln).

## Worked example

With `μ = 50` per metre, the thickness is `ln(2) / 50 ≈ 0.014 m` (made-up value).

## When it works

Use it for one radiation energy. A beam with several energies doesn't have the same half-value thickness after each layer. **Don't use this alone to design protection.**

## Common mistakes

- Thinking two layers block everything.
- Ignoring scattered radiation.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Radiation and matter](../radiation_and_matter.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Builds on:** [Radiation passing through a material](../radiation_attenuation/radiation_attenuation.md)
- **Related:** [Half-life](../../radioactivity/half_life/half_life.md)

## Sources

- <https://nvlpubs.nist.gov/nistpubs/Legacy/NSRDS/nbsnsrds29.pdf>: X-ray and gamma-ray attenuation coefficients
<!-- END GENERATED: links -->
