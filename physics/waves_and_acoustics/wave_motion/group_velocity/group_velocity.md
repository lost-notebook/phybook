---
tags: [rule, definition]
---

# Group velocity

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
v_g(k) = d(omega)/dk
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_g` | group velocity | `m/s` |
| `omega` | angular frequency as a function of wave number | `rad/s` |
| `k` | wave number | `rad/m` |

- **Assumes:** group of waves with similar wave numbers; frequency changes smoothly with wave number
- **Doesn't apply to:** groups that quickly change shape
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Group velocity is how fast the overall shape of a group of waves moves. If every frequency travels at the same speed, it equals the phase velocity.

## Worked example

If `ω = 300k`, both speeds are 300 m/s. For deep-water waves, where gravity matters most, group velocity is **half** the phase velocity.

## When it works

Use it when the group keeps its shape for a while. In materials that absorb strongly, it may not show how fast energy travels.

## Common mistakes

- Assuming it always equals phase velocity.
- Using it for a group that quickly changes shape.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Wave motion](../wave_motion.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md), [Optics](../../../../fields/field_optics.md)
- **Related:** [Phase velocity](../phase_velocity/phase_velocity.md), [Vibrations in a line of atoms](../../../condensed_matter/lattice_vibrations/lattice_wave_frequency/lattice_wave_frequency.md)

## Sources

- <https://web.mit.edu/2.016/www/handouts/2005Reading7.pdf>: Group velocity, and why it is half the phase velocity in deep water
<!-- END GENERATED: links -->
