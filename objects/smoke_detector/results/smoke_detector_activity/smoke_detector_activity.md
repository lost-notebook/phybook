---
tags: [result, derived]
---

# Smoke detector: source activity over time

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
A_c = A_0 * exp(-lam * t)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `A_c` | activity at time t | `Bq` |
| `A_0` | starting activity | `Bq` |
| `lam` | decay constant | `1/s` |
| `t` | time | `s` |

- **Conditions:** `A_0 >= 0`; `lam > 0`; `t >= 0`
- **Assumes:** one type of unstable nucleus; no new nuclei of this type are made; decay products aren't included
- **Doesn't apply to:** deciding when to replace a smoke detector; radiation safety decisions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the average activity of the original source as it decays. **Don't use this to decide when to replace a detector.** Its other parts can fail much sooner.

## Worked example

If activity starts at 30 000 Bq and `λt = 0.10`, it becomes `30000 × e^(−0.10) ≈ 27 100 Bq` (made-up values).

## When it works

Use a decay constant and time in matching units. Follow the replacement date on the detector, even if the source is still active.

## Common mistakes

- Keeping an expired detector because its source is still active.
- Using activity as radiation dose.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Ionisation smoke detector](../../smoke_detector.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Builds on:** [Radioactive activity](../../../../physics/nuclear_physics/radioactivity/radioactive_activity/radioactive_activity.md), [Radioactive decay](../../../../physics/nuclear_physics/radioactivity/radioactive_decay/radioactive_decay.md)
- **Situations:** [Ionisation smoke detector: Checking for smoke](../../situations/smoke_detector_monitoring.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/10-3-radioactive-decay>: Radioactive decay, half-life and activity
<!-- END GENERATED: links -->
