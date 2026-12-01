---
tags: [rule, experimental]
---

# Power loss in an optical fibre

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
P = P_0 * 10**(-a_dB * L / 10)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P` | optical power after distance L | `W` |
| `P_0` | power entering the fibre | `W` |
| `a_dB` | measured loss in decibels for each metre | `dB/m` |
| `L` | fibre length | `m` |

- **Conditions:** `P_0 > 0`; `a_dB >= 0`; `L >= 0`
- **Assumes:** same loss all along the fibre; loss matches the wavelength and conditions; no amplifiers
- **Doesn't apply to:** losses at joins, connectors or bends
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A fibre loses the same **fraction** of optical power over each equal length. Loss is usually given in decibels per kilometre, so convert it to match your length.

## Worked example

A 10 km fibre loses 0.20 dB per kilometre, or 2.0 dB in total. It keeps `10^(−2.0 / 10) ≈ 0.63` of its power (made-up values).

## When it works

Add losses from connections, joins and bends separately. Use the right wavelength, as loss can change a lot. **Never look into a fibre**, because its light may be invisible and dangerous.

## Common mistakes

- Mixing decibels per metre and per kilometre.
- Forgetting losses at joins and connectors.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Optical fibres](../optical_fibres.md)
- **Fields:** [Photonics](../../../../fields/field_photonics.md)
- **Used in results:** [Fibre-optic cable: length set by power loss](../../../../objects/fibre_optic_cable/results/fibre_optic_cable_length/fibre_optic_cable_length.md)
- **Related:** [Sound intensity level](../../../waves_and_acoustics/sound/sound_level/sound_level.md)
- **Situations:** [Fibre-optic cable: Sending light](../../../../objects/fibre_optic_cable/situations/fibre_optic_cable_sending.md)
- **Objects:** [Fibre-optic cable](../../../../objects/fibre_optic_cable/fibre_optic_cable.md)

## Sources

- <https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nbsspecialpublication637v2.pdf>: Measuring power loss in optical fibres
<!-- END GENERATED: links -->
