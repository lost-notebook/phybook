---
tags: [rule, derived]
---

# Malus's law

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
I = I_0 * cos(theta)**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | intensity after the polariser | `W/m^2` |
| `I_0` | intensity of the polarised light arriving | `W/m^2` |
| `theta` | angle between the light's polarisation and the polariser's axis | `rad` |

- **Conditions:** `I_0 >= 0`
- **Assumes:** light is already fully polarised in one direction; ideal polariser
- **Doesn't apply to:** light that isn't already polarised
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An ideal polariser lets through only the part of the light's electric field along its axis. Intensity depends on the field **squared**, so it depends on cosine squared. Lean uses `E = E_0 cos θ` and `I = K E²`.

## Worked example

Polarised light of 100 W/m² meets a polariser at 60°. The intensity that gets through is `100 × cos(60°)² = 25 W/m²` (made-up values).

## When it works

Use it for light that's already polarised. An ideal polariser lets through half of unpolarised light. Real ones absorb a little more.

## Common mistakes

- Forgetting to square the cosine.
- Using it for unpolarised light.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Polarisation](../polarisation.md)
- **Fields:** [Optics](../../../../fields/field_optics.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/1-7-polarization>: Malus's law
<!-- END GENERATED: links -->
