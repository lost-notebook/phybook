---
tags: [rule, derived]
---

# Damped oscillation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
gamma = b / (2 * m)
omega_d = sqrt(k / m - (b / (2 * m))**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `gamma` | how quickly the movement dies away | `1/s` |
| `b` | damping coefficient | `kg/s` |
| `m` | mass | `kg` |
| `omega_d` | angular frequency with damping | `rad/s` |
| `k` | spring constant | `N/m` |

- **Conditions:** `m > 0`; `b >= 0`; `k > 0`; `b**2 < 4*m*k`
- **Assumes:** damping force is proportional to speed and opposite to the motion; ideal spring; light damping, where b² < 4mk
- **Doesn't apply to:** strong damping; dry friction
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Damping makes movement die away like `e^(−γt)` and makes each cycle a little slower. Trying `x = A e^(−γt) cos(ω_d t + φ)` in `m x″ + b x′ + k x = 0` gives **two conditions**. Lean starts with those and solves them.

## Worked example

With `m = 0.50 kg`, `k = 200 N/m` and `b = 2.0 kg/s`, `γ = 2.0 / (2 × 0.50) = 2.0` per second. The angular frequency is `√(200 / 0.50 − 2.0²) ≈ 19.9` rad/s (made-up values).

## When it works

Use it for light damping proportional to speed. Dry friction and strong air drag make movement die away differently.

## Common mistakes

- Using it when the damping is too strong for the object to oscillate.
- Using it for dry friction.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Oscillations](../oscillations.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Related:** [Period of a mass on a spring](../spring_oscillator_period/spring_oscillator_period.md), [Critical damping](../critical_damping/critical_damping.md), [Forced vibration](../forced_amplitude/forced_amplitude.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-5-damped-oscillations>: Damped oscillation and its angular frequency
<!-- END GENERATED: links -->
