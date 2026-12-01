---
tags: [rule, derived]
---

# Critical damping

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
b_c = 2 * sqrt(m * k)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `b_c` | critical damping coefficient | `kg/s` |
| `m` | mass | `kg` |
| `k` | spring constant | `N/m` |

- **Conditions:** `m > 0`; `k > 0`
- **Assumes:** damping force is proportional to speed; ideal spring; critical damping, where b² = 4mk
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Critical damping is where a system just stops oscillating. Released from rest, it returns without passing the balance point. With less damping, it oscillates. With more, its slowest part dies away more slowly. Lean starts with the condition `b² = 4mk`.

## Worked example

With `m = 0.50 kg` and `k = 200 N/m`, critical damping is `2 × √(0.50 × 200) = 20 kg/s` (made-up values).

## When it works

Use it for an ideal spring with damping proportional to speed. Real devices, such as car suspension, often use less damping than this.

## Common mistakes

- Saying a critically damped system can never pass the balance point. It can if it starts with a strong enough push.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Oscillations](../oscillations.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Related:** [Damped oscillation](../damped_frequency/damped_frequency.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-5-damped-oscillations>: Critical damping
<!-- END GENERATED: links -->
