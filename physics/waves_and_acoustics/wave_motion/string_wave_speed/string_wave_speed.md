---
tags: [rule, derived]
---

# Wave speed on a string

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v = sqrt(F_T / mu)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | wave speed | `m/s` |
| `F_T` | string tension | `N` |
| `mu` | mass of each metre of string | `kg/m` |

- **Conditions:** `F_T > 0`; `mu > 0`
- **Assumes:** small waves; uniform, flexible string with constant tension; string stiffness and gravity can be ignored
- **Doesn't apply to:** stiff or thick strings; large waves
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Waves travel faster on a tight, light string. Imagine moving along with the wave. The string at its peak then follows a small arc of a circle. Lean uses the **small-angle** approximation, where the net force is `2F_T θ`, to balance the tension with the centripetal force.

## Worked example

A string has 80 N of tension and a mass of 0.0050 kg for each metre (made-up values). The speed is `√(80 / 0.0050) ≈ 126 m/s`.

## When it works

Use it for small waves on a thin string. Thick strings, such as piano bass strings, are stiff, which makes high frequencies travel faster.

## Common mistakes

- Using the string's total mass instead of its mass per metre.
- Mixing up tension and the wave's period.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Wave motion](../wave_motion.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md), [Acoustics](../../../../fields/field_acoustics.md)
- **Builds on:** [Centripetal force](../../../classical_mechanics/dynamics/centripetal_force/centripetal_force.md)
- **Used in results:** [Guitar string: lowest frequency](../../../../objects/guitar_string/results/guitar_string_frequency/guitar_string_frequency.md)
- **Related:** [Alfvén speed](../../../plasma_physics/plasma_waves/alfven_speed/alfven_speed.md), [Power of a wave on a string](../string_wave_power/string_wave_power.md)
- **Situations:** [Guitar string: After being plucked](../../../../objects/guitar_string/situations/guitar_string_plucked.md)
- **Objects:** [Guitar string](../../../../objects/guitar_string/guitar_string.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/16-3-wave-speed-on-a-stretched-string>: Wave speed from tension and mass per metre
<!-- END GENERATED: links -->
