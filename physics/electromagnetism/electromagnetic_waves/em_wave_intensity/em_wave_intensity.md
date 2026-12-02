---
tags: [rule, derived]
---

# Intensity of a light wave

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
I = c * eps_0 * E_0**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | intensity, the average power per area | `W/m^2` |
| `c` | speed of the wave | `m/s` |
| `eps_0` | permittivity of empty space | `F/m` |
| `E_0` | largest electric field in the wave | `V/m` |

- **Conditions:** `c > 0`; `eps_0 > 0`
- **Assumes:** plane wave in empty space; sine-shaped wave; averaged over many cycles
- **Doesn't apply to:** power at one instant; waves inside materials
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A light wave carries energy. Its **intensity** is how much power passes through each square metre, on average. It grows with the **square** of the electric field, so doubling the field gives four times the intensity. The proof starts from the average energy per cubic metre, `eps_0 * E_0**2 / 2`. That value already includes two steps from the source: the electric and magnetic fields carry equal energy because `E = c * B`, and averaging a squared sine wave gives a half.

## Worked example

A made-up wave has `E_0 = 3.0 V/m`. Its intensity is `I = 3.00 × 10⁸ × 8.85 × 10⁻¹² × 3.0² / 2 = 0.012 W/m²`.

## When it works

Use it for sine-shaped plane waves in empty space, averaged over time. The half comes from averaging; the power at one instant swings between zero and twice this value.

## Common mistakes

- Forgetting the half from averaging.
- Using the field's average instead of its largest value.
- Using it inside a material without changing the speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electromagnetic waves](../electromagnetic_waves.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Optics](../../../../fields/field_optics.md), [Photonics](../../../../fields/field_photonics.md)
- **Related:** [Electric and magnetic fields in a light wave](../em_wave_field_ratio/em_wave_field_ratio.md), [Pressure of light on an absorbing surface](../radiation_pressure/radiation_pressure.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/16-3-energy-carried-by-electromagnetic-waves>: Average energy carried by a plane wave and its intensity
<!-- END GENERATED: links -->
