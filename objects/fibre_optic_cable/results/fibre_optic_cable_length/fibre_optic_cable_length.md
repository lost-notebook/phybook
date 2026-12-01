---
tags: [result, derived]
---

# Fibre-optic cable: length set by power loss

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
L = (10 / a_dB) * log10(P_0 / P_min)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `L` | length where power falls to P_min | `m` |
| `a_dB` | loss in decibels for each metre | `dB/m` |
| `P_0` | power entering the fibre | `W` |
| `P_min` | chosen power at the far end | `W` |

- **Conditions:** `a_dB > 0`; `P_0 >= P_min`; `P_min > 0`
- **Assumes:** same loss throughout; no amplifiers or other losses
- **Doesn't apply to:** designing a real network without other losses and a margin
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the length where power falls to a chosen value, using only the fibre's own loss. Here, `log10` means the base-10 logarithm. **Don't use the receiver's lowest limit** without leaving a margin.

## Worked example

With 0.20 dB of loss each kilometre, power falls to one hundredth after `(10 / 0.20) × 2 = 100` km (made-up loss).

## When it works

Subtract losses at joins, connectors and bends, and leave a margin. Signal spreading may limit a real cable to a shorter length.

## Common mistakes

- Using a natural logarithm.
- Leaving no spare power at the receiver.
- Ignoring other losses.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Fibre-optic cable](../../fibre_optic_cable.md)
- **Fields:** [Photonics](../../../../fields/field_photonics.md)
- **Builds on:** [Power loss in an optical fibre](../../../../physics/optics/optical_fibres/fibre_loss/fibre_loss.md)
- **Situations:** [Fibre-optic cable: Sending light](../../situations/fibre_optic_cable_sending.md)

## Sources

- <https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nbsspecialpublication637v2.pdf>: Measuring power loss in optical fibres
<!-- END GENERATED: links -->
