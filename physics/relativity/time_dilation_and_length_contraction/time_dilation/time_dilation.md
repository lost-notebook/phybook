---
tags: [rule, derived]
---

# Time dilation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
dt = gam * dtau
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dt` | time between two events in the other frame | `s` |
| `gam` | Lorentz factor | none |
| `dtau` | time measured by a clock at both events (proper time) | `s` |

- **Conditions:** `dtau > 0`; `gam >= 1`
- **Assumes:** clock moves at constant velocity; gravity can be ignored
- **Doesn't apply to:** strong gravity
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A moving clock measures less time between two events at its own location. Lean uses a light clock. In the other frame, light follows a longer diagonal path at the **same speed**, so `(c₀Δt)² = (vΔt)² + (c₀Δτ)²`.

## Worked example

At `0.60c_0`, 10 s on the moving clock takes `1.25 × 10 = 12.5 s` in the other frame (made-up time).

## When it works

`dtau` must be measured by one clock at both events. Gravity can also affect clocks, so many real cases need both effects.

## Common mistakes

- Using it for events far apart without checking which time is proper time.
- Thinking you see your own clock run slowly.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Time dilation and length contraction](../time_dilation_and_length_contraction.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md)
- **Builds on:** [Lorentz factor](../../spacetime/lorentz_factor/lorentz_factor.md)
- **Used to derive:** [Length contraction](../length_contraction/length_contraction.md)
- **Related:** [Gravitational time dilation](../../relativistic_gravity/gravitational_time_dilation/gravitational_time_dilation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-3-time-dilation>: Time dilation from a light clock
<!-- END GENERATED: links -->
