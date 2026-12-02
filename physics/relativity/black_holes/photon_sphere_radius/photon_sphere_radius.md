---
tags: [rule, law]
---

# Radius where light can orbit a black hole

<!-- BEGIN GENERATED: facts -->
**Law**

```text
r_ph = 3 * G * M / c_0**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `r_ph` | radius of the light orbit, from the centre | `m` |
| `G` | gravitational constant | `m^3/(kg*s^2)` |
| `M` | mass of the black hole | `kg` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `G > 0`; `M > 0`; `c_0 > 0`
- **Assumes:** black hole that doesn't spin and has no charge; empty space around it
- **Doesn't apply to:** spinning black holes; charged black holes
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Close to a black hole, gravity is strong enough to bend light into a **circle**. This happens at 1.5 times the Schwarzschild radius. The orbit is **unstable**: a tiny nudge sends the light either into the black hole or away from it.

## Worked example

For a made-up black hole of `2.0 × 10³¹ kg`, `r_ph = 3 × 6.674 × 10⁻¹¹ × 2.0 × 10³¹ / (3.00 × 10⁸)² = 4.4 × 10⁴ m`.

## When it works

It is worked out in general relativity from the paths of light around a non-spinning black hole, which aren't in the library. Spinning black holes have different light orbits.

## Common mistakes

- Thinking light can stay in this orbit for a long time.
- Using it for spinning black holes.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Black holes](../black_holes.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md), [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Schwarzschild radius](../schwarzschild_radius/schwarzschild_radius.md)

## Sources

- <https://ocw.mit.edu/courses/8-033-introduction-to-relativity-and-spacetime-physics-fall-2024/mit8_033_f24_lec20.pdf>: The light orbit at r = 3GM/c², where light can circle the black hole but isn't stable
<!-- END GENERATED: links -->
