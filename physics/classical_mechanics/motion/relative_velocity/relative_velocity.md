---
tags: [rule, law]
---

# Relative velocity

<!-- BEGIN GENERATED: facts -->
**Law**

```text
v_AC = v_AB + v_BC
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_AC` | velocity of A measured from C | `m/s` |
| `v_AB` | velocity of A measured from B | `m/s` |
| `v_BC` | velocity of B measured from C | `m/s` |

- **Assumes:** speeds much lower than the speed of light; velocities along the same direction
- **Doesn't apply to:** speeds close to the speed of light
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Velocity depends on what you measure it from. To find A's velocity from C, add A's velocity from B to B's velocity from C.

## Worked example

You walk forward at 1.5 m/s inside a train moving at 20 m/s (made-up values). To someone on the ground, you're moving at `1.5 + 20 = 21.5 m/s`.

## When it works

It works at everyday speeds. In two or three dimensions, add each direction separately. Close to the speed of light, use special relativity.

## Common mistakes

- Mixing up the order. `v_AB` means A measured from B, and `v_BA = −v_AB`.
- Adding speeds when the directions are different.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Related:** [Lorentz transformation](../../../relativity/spacetime/lorentz_transformation/lorentz_transformation.md), [Relativistic velocity addition](../../../relativity/spacetime/relativistic_velocity_addition/relativistic_velocity_addition.md)
- **Situations:** [Football: Spinning through the air](../../../../objects/football/situations/football_in_flight.md)
- **Objects:** [Football](../../../../objects/football/football.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/4-5-relative-motion-in-one-and-two-dimensions>: Adding velocities measured from different reference frames
<!-- END GENERATED: links -->
