---
tags: [rule, law]
---

# Turning of an orbit from general relativity

<!-- BEGIN GENERATED: facts -->
**Law**

```text
dphi_dt = 6 * pi * G * M / (a * (1 - e**2) * P * c_0**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dphi_dt` | rate at which the orbit's closest point turns | `rad/s` |
| `G` | gravitational constant | `m^3/(kg*s^2)` |
| `M` | mass of the central body | `kg` |
| `a` | semi-major axis of the orbit | `m` |
| `e` | eccentricity of the orbit | none |
| `P` | time for one orbit | `s` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `G > 0`; `M > 0`; `a > 0`; `P > 0`; `c_0 > 0`; `e >= 0`; `e < 1`
- **Assumes:** weak gravity; small body orbiting a much heavier one; bound orbit
- **Doesn't apply to:** strong gravity; turning caused by other planets
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In Newton's gravity, a planet traces the same ellipse forever. General relativity adds a tiny extra pull, so the ellipse **slowly turns**. It is worked out in general relativity. For Mercury, this accounts for about 43 seconds of arc per century that Newton's gravity couldn't explain.

## Worked example

A made-up planet orbits a `2.0 × 10³⁰ kg` star with `a = 5.8 × 10¹⁰ m`, `e = 0.21` and `P = 7.6 × 10⁶ s`. Then `dphi_dt = 6π × 6.674 × 10⁻¹¹ × 2.0 × 10³⁰ / (5.8 × 10¹⁰ × (1 − 0.21²) × 7.6 × 10⁶ × (3.00 × 10⁸)²) = 6.6 × 10⁻¹⁴ rad/s`.

## When it works

It is the first correction to Newton's gravity, for weak gravity. Other planets also make orbits turn, much more than this, so measured turning must have their effect taken out first.

## Common mistakes

- Comparing it with the total measured turning without removing the pull of other planets.
- Using it in very strong gravity.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gravity](../relativistic_gravity.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md), [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Kepler's third law for a circular orbit](../../../astrophysics_and_cosmology/orbits/kepler_third_law/kepler_third_law.md)

## Sources

- <https://ocw.mit.edu/courses/8-033-introduction-to-relativity-and-spacetime-physics-fall-2024/mit8_033_f24_lec18.pdf>: Rate at which a relativistic orbit turns, applied to Mercury
<!-- END GENERATED: links -->
