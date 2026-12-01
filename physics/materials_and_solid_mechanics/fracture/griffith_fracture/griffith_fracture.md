---
tags: [rule, derived]
---

# Griffith's fracture stress

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
sigma_f = sqrt(2 * E * gam_s / (pi * a))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `sigma_f` | stress where the crack can start growing | `Pa` |
| `E` | Young's modulus | `Pa` |
| `gam_s` | energy needed to make each square metre of new surface | `J/m^2` |
| `a` | half the length of a crack inside the plate | `m` |

- **Conditions:** `E > 0`; `gam_s > 0`; `a > 0`
- **Assumes:** very brittle material; wide, thin plate with one crack through it; pulled at right angles to the crack; energy is used only to make new surfaces
- **Doesn't apply to:** tough metals without a measured energy; safety checks on real parts
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Even a small crack can make a brittle material much weaker. A growing crack releases stored elastic energy but needs energy to make **two new surfaces**.

At the critical stress, these balance. For each metre of plate thickness, the total energy change is `U(a) = 4aγ_s − πσ²a²/E`. Lean uses the fact that its slope is zero.

## Worked example

Glass has `E = 7.0 × 10¹⁰ Pa` and a surface energy of 1.0 J/m². With `a = 0.0010 m`, the stress is `√(2 × 7.0 × 10¹⁰ × 1.0 / (π × 0.0010)) ≈ 6.7 × 10⁶ Pa` (made-up values).

## When it works

Use it for very brittle materials, such as glass. In most metals, bending near the crack uses much more energy, so `2γ_s` is replaced by a measured value. Edge cracks need another factor. **Don't use this to check whether real parts are safe.**

## Common mistakes

- Using the full length of a crack inside the plate as `a`.
- Using surface energy alone for a tough metal.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fracture](../fracture.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md), [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Related:** [Paris's law for crack growth](../../fatigue/paris_crack_growth/paris_crack_growth.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19920021173/downloads/19920021173.pdf>: A crack of length 2a inside a large plate, with its energy, two new surfaces, fracture stress and the effect of yielding in metals (pages 2–3, PDF pages 10–11)
- <https://ocw.mit.edu/courses/3-11-mechanics-of-materials-fall-1999/e5bca953e1dbd0cd0376f0f77033dc0d_MIT3_11F99_frac.pdf>: The 1.12 edge-crack factor in Table 1 (page 8). Its energy calculation on pages 2–3 is for an edge crack, so it isn't used here
<!-- END GENERATED: links -->
