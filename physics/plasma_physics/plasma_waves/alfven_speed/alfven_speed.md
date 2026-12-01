---
tags: [rule, law]
---

# Alfvén speed

<!-- BEGIN GENERATED: facts -->
**Law**

```text
v_A = B / sqrt(mu_0 * rho)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_A` | Alfvén speed | `m/s` |
| `B` | size of the steady magnetic field | `T` |
| `mu_0` | permeability of empty space | `T*m/A` |
| `rho` | plasma mass density | `kg/m^3` |

- **Conditions:** `B >= 0`; `mu_0 > 0`; `rho > 0`
- **Assumes:** plasma acts like a fluid that conducts electricity perfectly; small waves with frequencies far below the ion cyclotron frequency; speed is much less than the speed of light
- **Doesn't apply to:** high-frequency plasma waves; speeds close to the speed of light
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Magnetic field lines in plasma can act a bit like stretched strings. The field helps pull the plasma back, while the **plasma's mass** slows its response. Stronger fields make these waves faster, and denser plasma makes them slower.

## Worked example

With `B = 1.0 T` and `ρ = 1.0 × 10⁻⁷ kg/m³`, the speed is `1.0 / √(1.2566 × 10⁻⁶ × 1.0 × 10⁻⁷) ≈ 2.8 × 10⁶ m/s` (made-up values).

## When it works

Use mass density, mostly from the ions. This speed applies along the field for shear waves. Other directions or plasma pressure can change wave speeds, depending on the type of wave. At higher frequencies, a fluid model may not work.

## Common mistakes

- Using the number of particles instead of mass density.
- Using it when the result is close to the speed of light.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Plasma waves](../plasma_waves.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md)
- **Related:** [Magnetic pressure](../../magnetohydrodynamics/magnetic_pressure/magnetic_pressure.md), [Wave speed on a string](../../../waves_and_acoustics/wave_motion/string_wave_speed/string_wave_speed.md)

## Sources

- <https://ocw.mit.edu/courses/22-611j-introduction-to-plasma-physics-i-fall-2003/75c75c5df51f8fba1b2a903fde937ddc_chap5.pdf>: Alfvén waves and their speed
<!-- END GENERATED: links -->
