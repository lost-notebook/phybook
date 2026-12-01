---
tags: [rule, derived]
---

# Radioactive decay

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
N = N_0 * exp(-lam * t)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `N` | average number of unstable nuclei left | none |
| `N_0` | starting number | none |
| `lam` | decay constant | `1/s` |
| `t` | time | `s` |

- **Conditions:** `N_0 > 0`; `lam > 0`; `t >= 0`
- **Assumes:** many unstable nuclei, or an average over repeated samples; constant decay constant; no new unstable nuclei are made
- **Doesn't apply to:** predicting the decay of one nucleus
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Each unstable nucleus decays at random, but a large number follows a predictable pattern. In each small time, a nearly fixed **fraction** decays. Lean uses `dN/dt = −λN` and calculus.

## Worked example

With `N_0 = 1.0 × 10⁶` and `λ = 0.010` per second, after 100 s there are about `1.0 × 10⁶ × e^(−0.010 × 100) ≈ 3.7 × 10⁵` nuclei left (made-up values).

## When it works

Use it for averages. You can't know exactly when one nucleus will decay. If decay products are radioactive too, include their decay as well.

## Common mistakes

- Predicting when one nucleus will decay.
- Thinking everything has decayed after two half-lives. One quarter is still left.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Radioactivity](../radioactivity.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Used to derive:** [Half-life](../half_life/half_life.md)
- **Used in results:** [Smoke detector: source activity over time](../../../../objects/smoke_detector/results/smoke_detector_activity/smoke_detector_activity.md)
- **Related:** [Energy released in a nuclear reaction](../../nuclear_reactions/nuclear_reaction_energy/nuclear_reaction_energy.md), [Radioactive activity](../radioactive_activity/radioactive_activity.md)
- **Situations:** [Ionisation smoke detector: Checking for smoke](../../../../objects/smoke_detector/situations/smoke_detector_monitoring.md)
- **Objects:** [Ionisation smoke detector](../../../../objects/smoke_detector/smoke_detector.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/10-3-radioactive-decay>: Radioactive decay, half-life and activity
<!-- END GENERATED: links -->
