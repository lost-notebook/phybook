---
tags: [rule, derived]
---

# Gravitational time dilation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
dtau = dt * sqrt(1 - R_s / r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dtau` | time on a still clock at distance r | `s` |
| `dt` | time on a still clock far away | `s` |
| `R_s` | Schwarzschild radius | `m` |
| `r` | Schwarzschild radial coordinate | `m` |

- **Conditions:** `dt >= 0`; `R_s >= 0`; `r > R_s`
- **Assumes:** still clock outside a round, non-spinning, uncharged mass; no other strong gravity
- **Doesn't apply to:** moving clocks; at or inside an event horizon; spinning masses when their spin matters
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Clocks deeper in gravity run more slowly than clocks far away. Lean starts with the Schwarzschild spacetime formula for a still clock: `(c₀Δτ)² = (1 − R_s/r)(c₀Δt)²`.

## Worked example

At `r = 2R_s`, the clock's rate is `√(1 − 1 / 2) ≈ 0.71` times that of the distant clock.

## When it works

It works only for **still clocks outside the horizon**. Moving clocks also have time dilation from motion. GPS must include both effects. Near a black hole, `r` isn't the distance you'd measure straight to its centre.

## Common mistakes

- Using it at or inside an event horizon.
- Leaving out the effect of motion for a satellite.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gravity](../relativistic_gravity.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md), [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Builds on:** [Schwarzschild radius](../../black_holes/schwarzschild_radius/schwarzschild_radius.md)
- **Used to derive:** [Energy of light climbing out of gravity](../gravitational_redshift/gravitational_redshift.md)
- **Describes the same effect as:** [Energy of light climbing out of gravity](../gravitational_redshift/gravitational_redshift.md)
- **Related:** [Time dilation](../../time_dilation_and_length_contraction/time_dilation/time_dilation.md)

## Sources

- <https://ocw.mit.edu/courses/8-033-introduction-to-relativity-and-spacetime-physics-fall-2024/mit8_033_f24_lec19.pdf>: Schwarzschild spacetime and clocks in gravity
<!-- END GENERATED: links -->
