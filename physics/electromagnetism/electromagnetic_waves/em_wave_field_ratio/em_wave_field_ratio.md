---
tags: [rule, derived]
---

# Electric and magnetic fields in a light wave

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E_0 = c * B_0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_0` | largest electric field in the wave | `V/m` |
| `B_0` | largest magnetic field in the wave | `T` |
| `c` | speed of the wave | `m/s` |

- **Conditions:** `c > 0`; `B_0 >= 0`
- **Assumes:** plane wave in empty space; sine-shaped wave
- **Doesn't apply to:** waves inside materials; points close to the source
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a light wave, the electric and magnetic fields rise and fall together. Their sizes are always linked: the **electric field is c times the magnetic field**. Because c is so large, the magnetic field in light is tiny in tesla. The source gets this from Faraday's law, which gives `B_0 = (k / omega) * E_0` for a wave with wave number `k` and angular frequency `omega`. The wave's speed is `omega / k`.

## Worked example

A made-up wave has `B_0 = 1.0 × 10⁻⁸ T`. Its electric field is `E_0 = 3.00 × 10⁸ × 1.0 × 10⁻⁸ = 3.0 V/m`.

## When it works

Use it for plane waves in empty space. The source covers only that case, so don't use it inside materials or for fields close to an antenna.

## Common mistakes

- Using it inside glass or water.
- Using it close to an antenna, where the wave isn't a plane wave yet.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electromagnetic waves](../electromagnetic_waves.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Optics](../../../../fields/field_optics.md)
- **Related:** [Speed of electromagnetic waves](../electromagnetic_wave_speed/electromagnetic_wave_speed.md), [Maxwell's equations (integral form)](../../maxwells_equations/maxwell_equations/maxwell_equations.md), [Intensity of a light wave](../em_wave_intensity/em_wave_intensity.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/16-2-plane-electromagnetic-waves>: The magnetic field of a plane wave, and the ratio E0/B0 = c
<!-- END GENERATED: links -->
