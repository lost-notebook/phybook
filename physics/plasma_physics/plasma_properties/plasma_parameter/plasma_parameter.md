---
tags: [rule, definition]
---

# Electrons in a Debye sphere

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
N_D = 4 * pi * n_e * lam_D**3 / 3
```

| Symbol | Meaning | Unit |
|---|---|---|
| `N_D` | electrons inside one Debye sphere | none |
| `n_e` | electrons in each cubic metre | `1/m^3` |
| `lam_D` | Debye length | `m` |

- **Conditions:** `n_e > 0`; `lam_D > 0`
- **Assumes:** both values are for the same plasma
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This counts electrons inside a sphere with a radius of one Debye length. When it's **much greater than 1**, many particles act together, so ordinary plasma shielding works well.

## Worked example

With `n_e = 10¹⁶` per m³ and `λ_D = 9.8 × 10⁻⁵ m`, `N_D = 4π × 10¹⁶ × (9.8 × 10⁻⁵)³ / 3 ≈ 39 000` (made-up values).

## When it works

Sources use different definitions for "plasma parameter", so check which one they mean. A large value alone isn't enough to show that a gas is a plasma.

## Common mistakes

- Comparing values from different definitions.
- Using this value alone to decide whether something is a plasma.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Plasma properties](../plasma_properties.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md)
- **Related:** [Electron Debye length](../debye_length/debye_length.md)
- **Situations:** [Neon sign: Starting to glow](../../../../objects/neon_sign/situations/neon_sign_starting.md)
- **Objects:** [Neon sign](../../../../objects/neon_sign/neon_sign.md)

## Sources

- <https://ocw.mit.edu/courses/22-611j-introduction-to-plasma-physics-i-fall-2003/0d55dc0f7c1c80046ebc862df0e8b314_chap1.pdf>: The plasma parameter
<!-- END GENERATED: links -->
