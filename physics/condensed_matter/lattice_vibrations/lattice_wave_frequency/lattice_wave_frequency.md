---
tags: [rule, derived]
---

# Vibrations in a line of atoms

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
omega = 2 * sqrt(K / m) * abs(sin(k * a / 2))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `omega` | angular frequency | `rad/s` |
| `K` | spring constant between neighbouring atoms | `N/m` |
| `m` | mass of each atom | `kg` |
| `k` | wave number | `rad/m` |
| `a` | distance between neighbouring atoms | `m` |

- **Conditions:** `K > 0`; `m > 0`; `a > 0`
- **Assumes:** long line of identical atoms; only nearest neighbours interact; small vibrations
- **Doesn't apply to:** crystals with several kinds of atom or long-range forces
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is a simple model of vibrations in a crystal. Long waves behave like sound, but frequency has a **highest possible value**. Lean uses a wave in which each atom moves like `cos(θ)`. Balancing the forces from both neighbours must work for every `θ`.

## Worked example

If `√(K/m) = 1.0 × 10¹³ rad/s` and `ka = π`, the frequency is `2 × 1.0 × 10¹³ × sin(90°) = 2.0 × 10¹³ rad/s` (made-up values).

## When it works

Real crystals vibrate in three dimensions, may have several kinds of atom and can have more complex forces. Use `−π/a ≤ k ≤ π/a` to avoid counting the same vibration twice.

## Common mistakes

- Using a straight-line formula for all wavelengths.
- Counting the same vibration again outside the basic range.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lattice vibrations](../lattice_vibrations.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Related:** [Two equal masses joined by springs](../../../classical_mechanics/oscillations/coupled_oscillators/coupled_oscillators.md), [Group velocity](../../../waves_and_acoustics/wave_motion/group_velocity/group_velocity.md)

## Sources

- <https://ocw.mit.edu/courses/8-334-statistical-mechanics-ii-statistical-physics-of-fields-spring-2014/ad9f1dde0c56577985cff4aa363d23c3_MIT8_334S14_Lec1.pdf>: Phonons and normal modes of a line of particles
<!-- END GENERATED: links -->
