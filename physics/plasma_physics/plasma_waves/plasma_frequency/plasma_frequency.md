---
tags: [rule, derived]
---

# Electron plasma frequency

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
omega_p = sqrt(n_e * e**2 / (eps_0 * m_e))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `omega_p` | electron plasma angular frequency | `rad/s` |
| `n_e` | electrons in each cubic metre | `1/m^3` |
| `e` | size of an electron's charge | `C` |
| `eps_0` | permittivity of empty space | `F/m` |
| `m_e` | electron mass | `kg` |

- **Conditions:** `n_e > 0`; `e > 0`; `eps_0 > 0`; `m_e > 0`
- **Assumes:** cold electrons move together while ions stay still; small movement; no magnetic field or collisions
- **Doesn't apply to:** large movements; significant magnetic fields or collisions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If a sheet of electrons shifts by `x`, it leaves extra positive charge behind. The electric field `n_e e x/ε₀` pulls the electrons back, so they oscillate. Lean combines this force with Newton's second law and simple harmonic motion.

## Worked example

With `n_e = 10¹⁶` per m³, `ω_p = √(10¹⁶ × (1.602 × 10⁻¹⁹)² / (8.854 × 10⁻¹² × 9.109 × 10⁻³¹)) ≈ 5.6 × 10⁹ rad/s` (made-up density).

## When it works

Divide by `2π` to get hertz. Hot electrons and magnetic fields can change plasma waves.

## Common mistakes

- Using angular frequency as a value in hertz.
- Using the mass of ions for electron oscillations.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Plasma waves](../plasma_waves.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md)
- **Builds on:** [Newton's second law](../../../classical_mechanics/dynamics/newton_second_law/newton_second_law.md), [Simple harmonic motion](../../../classical_mechanics/oscillations/simple_harmonic_motion/simple_harmonic_motion.md)
- **Related:** [Electron Debye length](../../plasma_properties/debye_length/debye_length.md), [Electric field](../../../electromagnetism/electrostatics/electric_field/electric_field.md)
- **Situations:** [Neon sign: Starting to glow](../../../../objects/neon_sign/situations/neon_sign_starting.md)
- **Objects:** [Neon sign](../../../../objects/neon_sign/neon_sign.md)

## Sources

- <https://descanso.jpl.nasa.gov/SciTechBook/series1/Goebel_03_Chap3_plasphys.pdf>: Electron plasma frequency
<!-- END GENERATED: links -->
