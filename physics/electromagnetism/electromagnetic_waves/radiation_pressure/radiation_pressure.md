---
tags: [rule, derived]
---

# Pressure of light on an absorbing surface

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
p = I / c
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p` | average pressure of the light | `Pa` |
| `I` | intensity of the light | `W/m^2` |
| `c` | speed of light | `m/s` |

- **Conditions:** `c > 0`; `I >= 0`
- **Assumes:** light hits the surface straight on; the surface absorbs all the light; averaged over many cycles
- **Doesn't apply to:** perfect mirrors (use 2 * I / c); light at an angle; surfaces that partly reflect
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Light carries momentum, so it pushes on whatever absorbs it. The push is tiny for everyday light, but it can steer spacecraft with large sails over long times. A **perfect mirror feels twice this pressure**, because the light bounces back. For an absorber, the source shows that the average pressure equals the light's average energy per cubic metre, and the intensity is that energy moving at the speed of light.

## Worked example

Made-up light with an intensity of 1360 W/m², close to sunlight above the air, is fully absorbed. The pressure is `p = 1360 / (3.00 × 10⁸) = 4.5 × 10⁻⁶ Pa`.

## When it works

Use it for light hitting a fully absorbing surface straight on. For a perfect mirror, double it. Surfaces that only partly reflect, and light hitting at an angle, aren't covered by this rule or its source.

## Common mistakes

- Using it for a mirror without doubling it.
- Using it for light at an angle.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electromagnetic waves](../electromagnetic_waves.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Optics](../../../../fields/field_optics.md), [Photonics](../../../../fields/field_photonics.md)
- **Related:** [Intensity of a light wave](../em_wave_intensity/em_wave_intensity.md), [Photon energy](../../../quantum_mechanics/quantum_states/photon_energy/photon_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/16-4-momentum-and-radiation-pressure>: Radiation pressure on an absorbing and on a reflecting surface
<!-- END GENERATED: links -->
