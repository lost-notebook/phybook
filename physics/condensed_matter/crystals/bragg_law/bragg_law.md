---
tags: [rule, derived]
---

# Bragg's law

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
2 * d * sin(theta) = m * lam
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d` | distance between layers of atoms | `m` |
| `theta` | angle between the beam and the layers | `rad` |
| `m` | whole number: 1, 2, 3, ... | none |
| `lam` | wavelength | `m` |

- **Conditions:** `d > 0`; `lam > 0`; `m is a whole number`
- **Assumes:** regular layers of atoms; incoming and outgoing beams make the same angle with the layers; wavelength doesn't change
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

X-rays reflecting from layers of atoms can add together. A wave reflecting from the next layer down travels an extra `2d sin θ`. At a bright angle, that's a **whole number of wavelengths**. Scientists use these angles to work out crystal structures.

## Worked example

With `d = 2.0 × 10⁻¹⁰ m`, `λ = 1.5 × 10⁻¹⁰ m` and `m = 1`, `sin θ = 1.5 × 10⁻¹⁰ / (2 × 2.0 × 10⁻¹⁰) = 0.375`, so the angle is about 22° (made-up values).

## When it works

Measure `θ` from the **layers of atoms**, not from a line at right angles to them. A bright angle can still be missing if waves from atoms inside the crystal pattern cancel.

## Common mistakes

- Measuring the angle from a line at right angles to the layers.
- Using the angle between the incoming and outgoing beams as `θ`. That angle is `2θ`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Crystals](../crystals.md)
- **Also in:** [Optics](../../../optics/optics.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Optics](../../../../fields/field_optics.md)
- **Related:** [Bright lines from a diffraction grating](../../../optics/diffraction/diffraction_grating_maxima/diffraction_grating_maxima.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/4-6-x-ray-diffraction>: Bragg's law for X-rays and crystals
<!-- END GENERATED: links -->
