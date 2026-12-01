---
tags: [rule, experimental]
---

# Muscle speed and force (Hill)

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
v / v_max = (1 - F / F_max) / (1 + C * F / F_max)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | speed at which the muscle gets shorter | `m/s` |
| `v_max` | measured highest shortening speed | `m/s` |
| `F` | muscle force | `N` |
| `F_max` | measured largest force at constant length | `N` |
| `C` | measured curve constant | none |

- **Conditions:** `v >= 0`; `v_max > 0`; `F >= 0`; `F <= F_max`; `F_max > 0`; `C >= 0`
- **Assumes:** muscle is fully active and getting shorter at a steady speed; all values match the same muscle, starting length and temperature
- **Doesn't apply to:** muscles being stretched; tired or partly active muscles, unless measured
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A muscle can lift a light load quickly, but moves more slowly when it has to make more force. At its largest force, its speed is zero.

## Worked example

If `F` is half of `F_max` and `C = 4.0`, speed is `(1 − 0.50) / (1 + 4.0 × 0.50) ≈ 0.17` times the maximum (made-up values).

## When it works

Use it only while an active muscle **gets shorter**. A muscle being stretched follows a different pattern. Tiredness and muscle length also matter.

## Common mistakes

- Using it while the muscle is being stretched.
- Assuming the same values work for every muscle.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Muscles](../muscles.md)
- **Fields:** [Biomechanics](../../../../fields/field_biomechanics.md)
- **Situations:** [Human arm holding a weight: Holding a weight still](../../../../objects/human_arm/situations/human_arm_holding.md)
- **Objects:** [Human arm holding a weight](../../../../objects/human_arm/human_arm.md)

## Sources

- <https://ocw.mit.edu/courses/20-310j-molecular-cellular-and-tissue-biomechanics-spring-2015/a1a4e39e9608b018dc8b98d462183b91_MIT20_310JS15_Lecture22.pdf>: Hill's equation for muscle force and speed
<!-- END GENERATED: links -->
