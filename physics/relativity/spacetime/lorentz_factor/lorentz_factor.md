---
tags: [rule, definition]
---

# Lorentz factor

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
gam = 1 / sqrt(1 - v**2 / c_0**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `gam` | Lorentz factor | none |
| `v` | speed between reference frames | `m/s` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `c_0 > 0`; `v >= 0`; `v < c_0`
- **Assumes:** both frames move at constant velocity; speed below light speed
- **Doesn't apply to:** strong gravity
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This factor shows how large effects of special relativity are. It's very close to 1 at everyday speeds and grows without limit near the speed of light.

## Worked example

At `v = 0.60c_0`, `γ = 1 / √(1 − 0.60²) = 1.25`.

## When it works

Use it when gravity can be ignored. It isn't defined at the speed of light.

## Common mistakes

- Using a speed at or above the speed of light.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Spacetime](../spacetime.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md)
- **Used to derive:** [Energy–momentum relation](../../relativistic_energy_and_momentum/energy_momentum_relation/energy_momentum_relation.md), [Spacetime interval](../spacetime_interval/spacetime_interval.md), [Time dilation](../../time_dilation_and_length_contraction/time_dilation/time_dilation.md)
- **Related:** [Relativistic momentum](../../relativistic_energy_and_momentum/relativistic_momentum/relativistic_momentum.md), [Lorentz transformation](../lorentz_transformation/lorentz_transformation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-3-time-dilation>: Time dilation and the Lorentz factor
<!-- END GENERATED: links -->
