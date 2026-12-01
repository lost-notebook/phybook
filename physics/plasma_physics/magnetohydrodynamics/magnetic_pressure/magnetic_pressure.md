---
tags: [rule, law]
---

# Magnetic pressure

<!-- BEGIN GENERATED: facts -->
**Law**

```text
p_B = B**2 / (2 * mu_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p_B` | magnetic pressure | `Pa` |
| `B` | size of the magnetic field | `T` |
| `mu_0` | permeability of empty space | `T*m/A` |

- **Conditions:** `mu_0 > 0`
- **Assumes:** classical magnetic field; fluid model of plasma; magnetic tension is handled separately
- **Doesn't apply to:** curved fields without magnetic tension
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Magnetic fields can push on plasma as if they have pressure. Curved magnetic field lines can also pull, an effect called **magnetic tension**. Include both when finding the full magnetic force.

## Worked example

A 1.0 T field has a pressure of `1.0² / (2 × 1.2566 × 10⁻⁶) ≈ 398 000 Pa` (made-up field).

## When it works

Pressure alone doesn't describe curved fields. Very fast or small-scale plasmas may need another model.

## Common mistakes

- Using only magnetic pressure when field lines are curved.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Magnetohydrodynamics](../magnetohydrodynamics.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Related:** [Plasma beta](../../confinement/plasma_beta/plasma_beta.md), [Alfvén speed](../../plasma_waves/alfven_speed/alfven_speed.md)

## Sources

- <https://ocw.mit.edu/courses/22-611j-introduction-to-plasma-physics-i-fall-2003/05a1bba54c1ba9ff2208355d70120ce0_chap4.pdf>: Magnetic and kinetic pressure in a plasma
<!-- END GENERATED: links -->
