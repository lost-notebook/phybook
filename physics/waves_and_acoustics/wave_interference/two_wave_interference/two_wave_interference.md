---
tags: [rule, derived]
---

# Interference of two equal waves

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
A_r = 2 * A * cos(phi / 2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `A_r` | combined amplitude, which can be negative | `m` |
| `A` | amplitude of each wave | `m` |
| `phi` | phase difference | `rad` |

- **Conditions:** `A > 0`
- **Assumes:** same amplitude, frequency and direction; constant phase difference; waves simply add
- **Doesn't apply to:** waves without a steady phase difference
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Two equal waves in step make a wave twice as large. Half a cycle apart, they cancel. Lean uses trigonometry to show that their sum is **one wave** with this amplitude. A negative value means the wave is flipped, and its size is the actual amplitude.

## Worked example

Two 1.0 cm waves have a phase difference of 60° (made-up values). Their combined amplitude is `2 × 1.0 × cos(30°) ≈ 1.7` cm.

## When it works

Use it when the waves keep the same phase difference. If it changes quickly, the pattern averages out.

## Common mistakes

- Forgetting to halve the phase difference.
- Using a path difference in metres as the phase difference.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Interference](../wave_interference.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md), [Acoustics](../../../../fields/field_acoustics.md), [Optics](../../../../fields/field_optics.md)
- **Builds on:** [Adding waves](../wave_superposition/wave_superposition.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/16-5-interference-of-waves>: Two waves with a phase difference
<!-- END GENERATED: links -->
