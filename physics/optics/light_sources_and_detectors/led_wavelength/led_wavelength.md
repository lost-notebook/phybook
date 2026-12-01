---
tags: [rule, derived]
---

# Approximate LED wavelength

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
lam = h * c_0 / E_g
```

| Symbol | Meaning | Unit |
|---|---|---|
| `lam` | approximate wavelength in empty space | `m` |
| `h` | Planck constant | `J*s` |
| `c_0` | speed of light in empty space | `m/s` |
| `E_g` | band gap | `J` |

- **Conditions:** `h > 0`; `c_0 > 0`; `E_g > 0`
- **Assumes:** photon energy is close to the band gap; light comes mainly from electrons and holes recombining across the gap
- **Doesn't apply to:** an exact LED colour; white LEDs that use extra materials
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An LED gives off light when electrons and holes recombine. In this simple model, each photon has about the band-gap energy, so a **larger band gap gives a shorter wavelength**.

## Worked example

A band gap of 2.0 eV is `3.20 × 10⁻¹⁹ J`. The wavelength is `6.626 × 10⁻³⁴ × 2.998 × 10⁸ / (3.20 × 10⁻¹⁹) ≈ 6.2 × 10⁻⁷ m`, which is red light (made-up band gap).

## When it works

A real LED gives off a range of wavelengths. Its peak can differ from this value and change with temperature. White LEDs often use extra materials that change the light's colour.

## Common mistakes

- Using an LED's supply voltage as its exact band gap.
- Expecting only one wavelength.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Light sources and detectors](../light_sources_and_detectors.md)
- **Also in:** [Condensed matter](../../../condensed_matter/condensed_matter.md)
- **Fields:** [Photonics](../../../../fields/field_photonics.md), [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Photon energy](../../../quantum_mechanics/quantum_states/photon_energy/photon_energy.md), [Wave speed, frequency and wavelength](../../../waves_and_acoustics/wave_motion/wave_speed/wave_speed.md)
- **Situations:** [Fibre-optic cable: Sending light](../../../../objects/fibre_optic_cable/situations/fibre_optic_cable_sending.md)
- **Objects:** [Fibre-optic cable](../../../../objects/fibre_optic_cable/fibre_optic_cable.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/6-2-photoelectric-effect>: Photon energy
- <https://openstax.org/books/university-physics-volume-3/pages/9-5-band-theory-of-solids>: Band gaps
<!-- END GENERATED: links -->
