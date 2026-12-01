---
tags: [rule, definition]
---

# Quality factor

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Q = m * omega_0 / b
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Q` | quality factor | none |
| `m` | mass | `kg` |
| `omega_0` | angular frequency without damping | `rad/s` |
| `b` | damping coefficient | `kg/s` |

- **Conditions:** `m > 0`; `omega_0 > 0`; `b > 0`
- **Assumes:** damping force is proportional to speed
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A high quality factor means the system loses little energy in each cycle. It keeps vibrating longer and has a narrow, strong resonance. A low value means movement dies away quickly.

## Worked example

With `m = 0.50 kg`, `ω_0 = 20 rad/s` and `b = 2.0 kg/s`, `Q = 0.50 × 20 / 2.0 = 5.0` (made-up values).

## When it works

Use this version for a mass on a spring. Electrical circuits use a matching definition. With light damping, `Q` is also about the resonant frequency divided by the width of the resonance peak, measured at half the highest power.

## Common mistakes

- Thinking a higher quality factor is always better. Car suspension needs a low one.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Oscillations](../oscillations.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Related:** [Forced vibration](../forced_amplitude/forced_amplitude.md), [Vibration size at the natural frequency](../../../waves_and_acoustics/resonance/resonance_amplitude/resonance_amplitude.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-6-forced-oscillations>: Quality factor and resonance
<!-- END GENERATED: links -->
