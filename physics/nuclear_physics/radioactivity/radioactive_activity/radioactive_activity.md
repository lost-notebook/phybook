---
tags: [rule, definition]
---

# Radioactive activity

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
A_c = lam * N
```

| Symbol | Meaning | Unit |
|---|---|---|
| `A_c` | average number of decays each second | `Bq` |
| `lam` | decay constant | `1/s` |
| `N` | number of unstable nuclei | none |

- **Conditions:** `lam > 0`; `N >= 0`
- **Assumes:** one type of unstable nucleus
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Activity is the average number of decays each second. **One becquerel (Bq) is one decay each second.**

## Worked example

With `λ = 0.010` per second and `3.7 × 10⁵` nuclei, the activity is `0.010 × 3.7 × 10⁵ = 3700 Bq` (made-up values).

## When it works

Add the activities of different types of unstable nuclei. Activity alone doesn't show how harmful a source is. The type and energy of radiation, distance and exposure all matter.

## Common mistakes

- Treating activity as dose.
- Assuming every decay gives off one gamma ray.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Radioactivity](../radioactivity.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Used in results:** [Smoke detector: source activity over time](../../../../objects/smoke_detector/results/smoke_detector_activity/smoke_detector_activity.md)
- **Related:** [Radioactive decay](../radioactive_decay/radioactive_decay.md)
- **Situations:** [Ionisation smoke detector: Checking for smoke](../../../../objects/smoke_detector/situations/smoke_detector_monitoring.md)
- **Objects:** [Ionisation smoke detector](../../../../objects/smoke_detector/smoke_detector.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/10-3-radioactive-decay>: Radioactive decay, half-life and activity
<!-- END GENERATED: links -->
