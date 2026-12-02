---
tags: [rule, derived]
---

# Speed of electromagnetic waves

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
c_0 = 1 / sqrt(eps_0 * mu_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `c_0` | speed of light in empty space | `m/s` |
| `eps_0` | permittivity of empty space | `F/m` |
| `mu_0` | permeability of empty space | `T*m/A` |

- **Conditions:** `eps_0 > 0`; `mu_0 > 0`
- **Assumes:** plane wave in empty space; classical physics
- **Doesn't apply to:** light in materials
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Maxwell's equations allow electric and magnetic fields to make a wave even in empty space. For a plane wave, Faraday's law gives `E = c₀B`, and the Ampère–Maxwell law gives `B = μ₀ε₀c₀E`. Lean combines them to find the **speed of light**.

## Worked example

With `ε₀ ≈ 8.854 × 10⁻¹² F/m` and `μ₀ ≈ 1.2566 × 10⁻⁶ T·m/A`, the speed is `1 / √(8.854 × 10⁻¹² × 1.2566 × 10⁻⁶) ≈ 3.00 × 10⁸ m/s`.

## When it works

It works in empty space. In materials, the phase speed depends on frequency and the material. Light's speed in empty space doesn't depend on the source's motion.

## Common mistakes

- Using empty-space values inside a material.
- Thinking light needs a material to travel through.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electromagnetic waves](../electromagnetic_waves.md)
- **Also in:** [Optics](../../../optics/optics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Optics](../../../../fields/field_optics.md)
- **Related:** [Maxwell's equations (integral form)](../../maxwells_equations/maxwell_equations/maxwell_equations.md), [Wave equation](../../../waves_and_acoustics/wave_motion/wave_equation/wave_equation.md), [Refractive index](../../../optics/refraction/refractive_index/refractive_index.md), [Electric and magnetic fields in a light wave](../em_wave_field_ratio/em_wave_field_ratio.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/16-2-plane-electromagnetic-waves>: Electromagnetic waves and the speed of light
<!-- END GENERATED: links -->
