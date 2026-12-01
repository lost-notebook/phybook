---
tags: [rule, derived]
---

# Numerical aperture of an optical fibre

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
NA = sqrt(n_1**2 - n_2**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `NA` | numerical aperture | none |
| `n_1` | refractive index of the fibre's core | none |
| `n_2` | refractive index around the core (cladding) | none |

- **Conditions:** `n_2 > 0`; `n_1 > n_2`; `NA <= 1`
- **Assumes:** core and cladding each have one refractive index; light enters from air through a flat end; light treated as rays through the fibre's middle; NA is no more than 1
- **Doesn't apply to:** fibres so narrow that rays don't describe the light; bent fibres
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Numerical aperture shows the range of angles of light a fibre can guide. Light must hit the core's edge above the critical angle. Lean combines Snell's law at the end of the fibre with the critical angle and the geometry inside.

## Worked example

With `n_1 = 1.48` and `n_2 = 1.46`, `NA = √(1.48² − 1.46²) ≈ 0.24` (made-up values). The largest angle from the middle line is about 14° in air.

## When it works

Use it for fibres wide enough for the ray model. Very narrow fibres need wave optics. A bent fibre can lose light.

## Common mistakes

- Using the angle inside the fibre as the angle in air.
- Swapping the two indices.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Optical fibres](../optical_fibres.md)
- **Fields:** [Photonics](../../../../fields/field_photonics.md), [Optics](../../../../fields/field_optics.md)
- **Builds on:** [Snell's law](../../refraction/snells_law/snells_law.md), [Critical angle](../../reflection/critical_angle/critical_angle.md)
- **Related:** [Fibre V number](../fibre_v_number/fibre_v_number.md)
- **Situations:** [Fibre-optic cable: Sending light](../../../../objects/fibre_optic_cable/situations/fibre_optic_cable_sending.md)
- **Objects:** [Fibre-optic cable](../../../../objects/fibre_optic_cable/fibre_optic_cable.md)

## Sources

- <https://ocw.mit.edu/courses/3-46-photonic-materials-and-devices-spring-2006/2229d0701ea240ed993e2a499432519b_3_46l5_waveguide.pdf>: Numerical aperture and how much light a fibre accepts
<!-- END GENERATED: links -->
