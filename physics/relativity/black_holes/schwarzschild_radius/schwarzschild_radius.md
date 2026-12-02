---
tags: [rule, definition]
---

# Schwarzschild radius

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
R_s = 2 * G * M / c_0**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R_s` | Schwarzschild radius | `m` |
| `G` | gravitational constant | `N*m^2/kg^2` |
| `M` | mass | `kg` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `G > 0`; `M > 0`; `c_0 > 0`
- **Assumes:** mass has no spin or electric charge; space outside is otherwise empty
- **Doesn't apply to:** spinning or charged black holes
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If all this mass is inside this radius, it forms a black hole. For a non-spinning black hole, this is the size of its **event horizon**, from which light can't escape.

## Worked example

For the Sun, with a mass of `1.99 × 10³⁰ kg`, this is `2 × 6.67 × 10⁻¹¹ × 1.99 × 10³⁰ / (2.998 × 10⁸)² ≈ 2950 m`. The Sun is much larger, so it isn't a black hole.

## When it works

The Newtonian escape-speed formula gives the same size, but that isn't a full explanation of black holes. Spinning black holes need a different formula.

## Common mistakes

- Thinking a black hole sucks in everything, however far away.
- Using it without changes for a fast-spinning black hole.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Black holes](../black_holes.md)
- **Also in:** [Astrophysics and cosmology](../../../astrophysics_and_cosmology/astrophysics_and_cosmology.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md), [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Used to derive:** [Energy of light climbing out of gravity](../../relativistic_gravity/gravitational_redshift/gravitational_redshift.md), [Gravitational time dilation](../../relativistic_gravity/gravitational_time_dilation/gravitational_time_dilation.md)
- **Related:** [Radius where light can orbit a black hole](../photon_sphere_radius/photon_sphere_radius.md), [Einstein field equations](../../curved_spacetime/einstein_field_equations/einstein_field_equations.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/13-7-einsteins-theory-of-gravity>: Black holes and the Schwarzschild radius
<!-- END GENERATED: links -->
