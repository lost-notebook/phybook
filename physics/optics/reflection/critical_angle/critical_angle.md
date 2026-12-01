---
tags: [rule, derived]
---

# Critical angle

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
sin(theta_c) = n_2 / n_1
```

| Symbol | Meaning | Unit |
|---|---|---|
| `theta_c` | critical angle | `rad` |
| `n_2` | refractive index of the outer material | none |
| `n_1` | refractive index of the material the light starts in | none |

- **Conditions:** `n_2 > 0`; `n_1 > n_2`
- **Assumes:** light starts in the material with the higher index; smooth boundary and very little absorption
- **Doesn't apply to:** light starting in the material with the lower index
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

At the critical angle, light would travel along the boundary. Above it, **all the light reflects inside**. Optical fibres use this effect.

## Worked example

For glass with `n = 1.5` in air, `sin θ_c = 1.0 / 1.5 ≈ 0.67`, so the critical angle is about 42° (made-up values).

## When it works

It happens only when light starts in the material with the **higher** index. A little of the light's field extends past the boundary, so another object very close to it can change the reflection.

## Common mistakes

- Using it for light going from air into glass.
- Swapping the two indices.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Reflection](../reflection.md)
- **Fields:** [Optics](../../../../fields/field_optics.md), [Photonics](../../../../fields/field_photonics.md)
- **Builds on:** [Snell's law](../../refraction/snells_law/snells_law.md)
- **Used to derive:** [Numerical aperture of an optical fibre](../../optical_fibres/fibre_numerical_aperture/fibre_numerical_aperture.md)
- **Situations:** [Fibre-optic cable: Sending light](../../../../objects/fibre_optic_cable/situations/fibre_optic_cable_sending.md)
- **Objects:** [Fibre-optic cable](../../../../objects/fibre_optic_cable/fibre_optic_cable.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/1-4-total-internal-reflection>: Critical angle and total internal reflection
<!-- END GENERATED: links -->
