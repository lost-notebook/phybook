---
tags: [rule, definition]
---

# Electron Debye length

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
lam_D = sqrt(eps_0 * k_B * T_e / (n_e * e**2))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `lam_D` | electron Debye length | `m` |
| `eps_0` | permittivity of empty space | `F/m` |
| `k_B` | Boltzmann constant | `J/K` |
| `T_e` | electron temperature | `K` |
| `n_e` | electrons in each cubic metre | `1/m^3` |
| `e` | size of an electron's charge | `C` |

- **Conditions:** `eps_0 > 0`; `k_B > 0`; `T_e > 0`; `n_e > 0`; `e > 0`
- **Assumes:** only electrons move to shield the charge; small voltage changes; many electrons within one Debye length
- **Doesn't apply to:** plasmas with too few electrons within one Debye length
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Free electrons move to shield electric charges in a plasma. The Debye length shows how far an electric disturbance reaches before this shielding makes it much weaker. A plasma should be **much larger** than this length.

## Worked example

With `T_e = 20 000 K` and `n_e = 10¹⁶` per m³, the electron Debye length is about 9.8 × 10⁻⁵ m (made-up values).

## When it works

If ions also move fast enough to shield charges, include their effect. Some sources include both electrons and ions, giving a different length.

## Common mistakes

- Using a temperature in electronvolts without converting it.
- Comparing values without checking whether ions are included.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Plasma properties](../plasma_properties.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md)
- **Related:** [Electrons in a Debye sphere](../plasma_parameter/plasma_parameter.md), [Electron plasma frequency](../../plasma_waves/plasma_frequency/plasma_frequency.md)
- **Situations:** [Neon sign: Starting to glow](../../../../objects/neon_sign/situations/neon_sign_starting.md)
- **Objects:** [Neon sign](../../../../objects/neon_sign/neon_sign.md)

## Sources

- <https://ocw.mit.edu/courses/22-611j-introduction-to-plasma-physics-i-fall-2003/0d55dc0f7c1c80046ebc862df0e8b314_chap1.pdf>: Debye shielding and the Debye length
<!-- END GENERATED: links -->
