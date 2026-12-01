---
tags: [rule, derived]
---

# Vibration size at the natural frequency

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
A = F_0 / (b * omega_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `A` | size of the steady vibration, from the balance point | `m` |
| `F_0` | largest driving force | `N` |
| `b` | damping coefficient | `kg/s` |
| `omega_0` | natural angular frequency without damping | `rad/s` |

- **Conditions:** `F_0 >= 0`; `b > 0`; `omega_0 > 0`
- **Assumes:** ideal spring with damping proportional to speed; driven at its natural frequency without damping; starting movement has died away
- **Doesn't apply to:** other driving frequencies; vibrations beyond the spring's linear range
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

At this frequency, the spring and mass terms cancel, leaving **damping** to limit the vibration. With little damping, a small repeated force can build up a large vibration. Lean uses the forced vibration rule with `k = mω₀²`.

## Worked example

With `F₀ = 2.0 N`, `b = 0.50 kg/s` and `ω₀ = 20 rad/s`, the size is `2.0 / (0.50 × 20) = 0.20 m` (made-up values).

## When it works

The largest vibration happens slightly **below** this frequency. With light damping, the two are very close. Very large vibrations can break the spring's simple model.

## Common mistakes

- Using it at any driving frequency.
- Thinking damping doesn't matter at resonance.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Resonance](../resonance.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md), [Acoustics](../../../../fields/field_acoustics.md)
- **Builds on:** [Forced vibration](../../../classical_mechanics/oscillations/forced_amplitude/forced_amplitude.md)
- **Related:** [Quality factor](../../../classical_mechanics/oscillations/quality_factor/quality_factor.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-6-forced-oscillations>: Amplitude of a forced, damped vibration and resonance
<!-- END GENERATED: links -->
