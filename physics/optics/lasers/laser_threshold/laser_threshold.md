---
tags: [rule, derived]
---

# Laser gain needed to start

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
g_th = a_l - log(R_1 * R_2) / (2 * L)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `g_th` | gain needed for each metre | `1/m` |
| `a_l` | loss for each metre inside the laser | `1/m` |
| `R_1` | fraction of power reflected by mirror 1 | none |
| `R_2` | fraction of power reflected by mirror 2 | none |
| `L` | distance between the mirrors | `m` |

- **Conditions:** `a_l >= 0`; `R_1 > 0`; `R_1 <= 1`; `R_2 > 0`; `R_2 <= 1`; `L > 0`
- **Assumes:** gain and loss are even between two mirrors; all other losses are included; steady light at the laser's threshold; the laser light is well matched to the mirrors
- **Doesn't apply to:** building a laser or deciding whether it's safe
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A laser starts when light gains back all the power it loses on one **round trip**. This includes losses at both mirrors. Lean starts with `R₁R₂e^(2(g − α)L) = 1`. Here, `log` means the natural logarithm (ln), and gain is measured for **power**.

## Worked example

With no inside loss, `R_1 = 1.00`, `R_2 = 0.90` and `L = 0.50 m`, the gain needed is `−ln(1.00 × 0.90) / (2 × 0.50) ≈ 0.11` per metre (made-up values).

## When it works

Use power gain, not field gain, which is half as large. Gain usually falls as the light gets stronger. **Never look into a laser beam or its reflection.** This isn't a guide to building a laser.

## Common mistakes

- Using mirror values for the electric field instead of power.
- Forgetting the light travels both ways.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lasers](../lasers.md)
- **Fields:** [Photonics](../../../../fields/field_photonics.md)
- **Situations:** [Fibre-optic cable: Sending light](../../../../objects/fibre_optic_cable/situations/fibre_optic_cable_sending.md)
- **Objects:** [Fibre-optic cable](../../../../objects/fibre_optic_cable/fibre_optic_cable.md)

## Sources

- <https://ocw.mit.edu/courses/6-772-compound-semiconductor-devices-spring-2003/defa5780efb00b9a838f9d6ef85cee0e_lecture20.pdf>: The round trip between two mirrors and the threshold gain (slides 11 and 12)
<!-- END GENERATED: links -->
