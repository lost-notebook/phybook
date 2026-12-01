---
tags: [rule, definition]
---

# Fibre V number

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
V_f = 2 * pi * a * NA / lam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_f` | V number | none |
| `a` | radius of the fibre's core | `m` |
| `NA` | numerical aperture | none |
| `lam` | wavelength in empty space | `m` |

- **Conditions:** `a > 0`; `NA > 0`; `lam > 0`
- **Assumes:** round core and cladding, each with one refractive index; the two indices are close
- **Doesn't apply to:** fibre designs with a different single-mode limit
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The V number helps show how many patterns of light, called **modes**, a fibre can carry. In this ideal fibre, below about 2.405 there's one pattern, with two possible polarisations.

## Worked example

With `a = 4.0 × 10⁻⁶ m`, `NA = 0.12` and `λ = 1.55 × 10⁻⁶ m`, `V_f = 2π × 4.0 × 10⁻⁶ × 0.12 / (1.55 × 10⁻⁶) ≈ 1.9` (made-up values). It carries one pattern.

## When it works

Use the 2.405 limit for this type of round fibre. Other designs have different limits. Above it, the V number by itself isn't an exact count of modes.

## Common mistakes

- Using the core's diameter as `a`.
- Using the wavelength inside the glass.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Optical fibres](../optical_fibres.md)
- **Fields:** [Photonics](../../../../fields/field_photonics.md)
- **Related:** [Numerical aperture of an optical fibre](../fibre_numerical_aperture/fibre_numerical_aperture.md)
- **Situations:** [Fibre-optic cable: Sending light](../../../../objects/fibre_optic_cable/situations/fibre_optic_cable_sending.md)
- **Objects:** [Fibre-optic cable](../../../../objects/fibre_optic_cable/fibre_optic_cable.md)

## Sources

- <https://ocw.mit.edu/courses/3-46-photonic-materials-and-devices-spring-2006/2229d0701ea240ed993e2a499432519b_3_46l5_waveguide.pdf>: The V number and when only one pattern of light is guided
<!-- END GENERATED: links -->
