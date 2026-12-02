---
tags: [rule, law]
---

# W boson mass from the Higgs field

<!-- BEGIN GENERATED: facts -->
**Law**

```text
m_W = g_w * v_h / (2 * c_0**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `m_W` | W boson mass | `kg` |
| `g_w` | weak SU(2) coupling strength | none |
| `v_h` | Higgs vacuum value, about 246 GeV, as an energy | `J` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `g_w > 0`; `v_h > 0`; `c_0 > 0`
- **Assumes:** Standard Model with one Higgs doublet; lowest-order formula; vacuum field in the doublet is v_h divided by the square root of 2
- **Doesn't apply to:** accurate work without higher-order corrections; models beyond the Standard Model
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The Higgs field has a value everywhere, even in empty space. W bosons interact with it, which **gives them mass**. Photons don't get mass from this field. The MIT slide sets the speed of light to 1. This version includes it, so the result is in kilograms.

## Worked example

With `g_w = 0.65` and `v_h = 246 GeV`, `m_W c₀²` is `0.65 × 246 / 2 ≈ 80 GeV`.

## When it works

Some sources define the vacuum value without the square root of 2, so check before using this. Accurate work needs more terms and values at the right energy scale.

## Common mistakes

- Using about 174 GeV, which is 246 GeV divided by `√2`, as `v_h`.
- Thinking most of the mass of everyday objects comes from the Higgs field. Most comes from strong-force energy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Higgs mechanism](../higgs_mechanism.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Related:** [Estimated range of a force](../../electroweak_force/exchange_force_range/exchange_force_range.md), [Relativistic energy](../../../relativity/relativistic_energy_and_momentum/relativistic_energy/relativistic_energy.md), [Couplings of the electroweak force](../../electroweak_force/electroweak_mixing/electroweak_mixing.md)

## Sources

- <https://ocw.mit.edu/courses/8-701-introduction-to-nuclear-and-particle-physics-fall-2020/38973fb7c4c33b3cedf0c67f9430df39_MIT8_701f20_lec7.1.pdf>: W and Z boson masses from the Higgs mechanism (slides 9–11)
<!-- END GENERATED: links -->
