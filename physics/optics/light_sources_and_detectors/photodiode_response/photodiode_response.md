---
tags: [rule, derived]
---

# Photodiode response

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
R_p = eta_q * e * lam / (h * c_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R_p` | current for each watt of light | `A/W` |
| `eta_q` | quantum efficiency, from 0 to 1 | none |
| `e` | size of an electron's charge | `C` |
| `lam` | wavelength in empty space | `m` |
| `h` | Planck constant | `J*s` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `eta_q >= 0`; `eta_q <= 1`; `e > 0`; `lam > 0`; `h > 0`; `c_0 > 0`
- **Assumes:** steady light with one wavelength; each useful photon adds one electron's charge to the current; no built-in current gain; current from no light is handled separately
- **Doesn't apply to:** detectors with built-in gain; detectors overloaded by bright light
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Quantum efficiency is the fraction of photons that produce current. Each useful photon adds one electron's charge. Lean uses `i = ηePλ/(hc₀)` after working out photon energy.

## Worked example

With `η_q = 0.80` at 850 nm, the response is `0.80 × 1.602 × 10⁻¹⁹ × 8.50 × 10⁻⁷ / (6.626 × 10⁻³⁴ × 2.998 × 10⁸) ≈ 0.55 A/W` (made-up values).

## When it works

Quantum efficiency depends on wavelength. Photons with much less energy than the band gap create little current. Detectors with built-in gain need an extra factor. Very bright light can overload a detector.

## Common mistakes

- Using one quantum efficiency for every wavelength.
- Including current that flows when there's no light.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Light sources and detectors](../light_sources_and_detectors.md)
- **Also in:** [Electromagnetism](../../../electromagnetism/electromagnetism.md)
- **Fields:** [Photonics](../../../../fields/field_photonics.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Photon energy](../../../quantum_mechanics/quantum_states/photon_energy/photon_energy.md), [Wave speed, frequency and wavelength](../../../waves_and_acoustics/wave_motion/wave_speed/wave_speed.md)
- **Situations:** [Fibre-optic cable: Sending light](../../../../objects/fibre_optic_cable/situations/fibre_optic_cable_sending.md)
- **Objects:** [Fibre-optic cable](../../../../objects/fibre_optic_cable/fibre_optic_cable.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20000075199/downloads/20000075199.pdf>: The response formula with a separate gain G, which is 1 here, dark current, and the drop near the band gap (equations 4–7, pages 5–6 and 9, PDF pages 10–11 and 14)
- <https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=841265>: Quantum efficiency as electrons per photon, response at different wavelengths and the effect of bright light (pages 35 and 68–69, PDF pages 44 and 77–78). The formula above doesn't use this source's air refractive index
<!-- END GENERATED: links -->
