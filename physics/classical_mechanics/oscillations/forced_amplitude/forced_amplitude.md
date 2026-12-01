---
tags: [rule, derived]
---

# Forced vibration

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
A = F_0 / sqrt((k - m * omega**2)**2 + (b * omega)**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `A` | size of the steady vibration, from the balance point | `m` |
| `F_0` | largest driving force | `N` |
| `k` | spring constant | `N/m` |
| `m` | mass | `kg` |
| `omega` | driving angular frequency | `rad/s` |
| `b` | damping coefficient | `kg/s` |

- **Conditions:** `F_0 >= 0`; `k > 0`; `m > 0`; `omega > 0`; `b > 0`
- **Assumes:** ideal spring with damping proportional to speed; driving force follows a sine wave; starting movement has died away
- **Doesn't apply to:** the moments just after the force starts; movement beyond the spring's linear range
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A driving force makes a system vibrate at the **driving frequency**. With light damping, movement is largest near its natural frequency, which is called **resonance**. Lean uses complex numbers, where `(k − mω²) + jbω` links movement to the driving force.

## Worked example

With `k = 200 N/m`, `m = 0.50 kg`, `b = 2.0 kg/s`, `F_0 = 1.0 N` and `ω = 20 rad/s`, the size is `1.0 / √((200 − 0.50 × 20²)² + (2.0 × 20)²) = 0.025 m` (made-up values).

## When it works

Use it after the starting movement dies away. Near resonance, movement can become so large that the spring no longer follows Hooke's law, or something breaks.

## Common mistakes

- Using it just after the force starts.
- Expecting the system to vibrate steadily at its natural frequency, instead of the driving frequency.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Oscillations](../oscillations.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Used to derive:** [Vibration size at the natural frequency](../../../waves_and_acoustics/resonance/resonance_amplitude/resonance_amplitude.md)
- **Related:** [Damped oscillation](../damped_frequency/damped_frequency.md), [AC impedance of a series RLC circuit](../../../electromagnetism/circuits/rlc_impedance/rlc_impedance.md), [Quality factor](../quality_factor/quality_factor.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-6-forced-oscillations>: Amplitude of a forced oscillation, and resonance
<!-- END GENERATED: links -->
