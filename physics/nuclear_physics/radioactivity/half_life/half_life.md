---
tags: [rule, derived]
---

# Half-life

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
t_h = log(2) / lam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `t_h` | half-life | `s` |
| `lam` | decay constant | `1/s` |

- **Conditions:** `lam > 0`
- **Assumes:** constant decay constant
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

One half-life is the time for half of a large number of unstable nuclei to decay. Here, `log` means the natural logarithm (ln).

## Worked example

With `λ = 0.010` per second, the half-life is `ln(2) / 0.010 ≈ 69 s` (made-up value).

## When it works

It works for one type of unstable nucleus. After each half-life, half of what **remains** decays.

## Common mistakes

- Thinking the same number decays in every half-life.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Radioactivity](../radioactivity.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Builds on:** [Radioactive decay](../radioactive_decay/radioactive_decay.md)
- **Related:** [Half-value layer](../../radiation_and_matter/half_value_layer/half_value_layer.md)
- **Situations:** [Ionisation smoke detector: Checking for smoke](../../../../objects/smoke_detector/situations/smoke_detector_monitoring.md)
- **Objects:** [Ionisation smoke detector](../../../../objects/smoke_detector/smoke_detector.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/10-3-radioactive-decay>: Radioactive decay, half-life and activity
<!-- END GENERATED: links -->
