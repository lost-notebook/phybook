---
tags: [rule, law]
---

# Redshift from the expansion of space

<!-- BEGIN GENERATED: facts -->
**Law**

```text
1 + z = a_o / a_e
```

| Symbol | Meaning | Unit |
|---|---|---|
| `z` | cosmological redshift | none |
| `a_o` | scale factor when the light is seen | none |
| `a_e` | scale factor when the light was sent out | none |

- **Conditions:** `a_e > 0`; `a_o > 0`
- **Assumes:** expanding universe that is the same everywhere; sender and receiver move only with the expansion
- **Doesn't apply to:** Doppler shift from a galaxy's own motion; gravitational redshift
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As space expands, light travelling through it is **stretched** by the same factor. So if the universe has doubled in size since light set out, its wavelength has doubled too, and `z = 1`. This is the same redshift that the definition `z = (lam_o - lam_e) / lam_e` measures.

## Worked example

Light sent when the universe was a third of its present size has `1 + z = 1 / 0.33 = 3.0`, so `z = 2.0` (made-up value).

## When it works

It describes stretching by expansion. Galaxies' own motion gives a separate Doppler shift, and gravity can give another. These combine by multiplying `1 + z` values, not by adding redshifts.

## Common mistakes

- Treating cosmological redshift as an ordinary Doppler shift.
- Adding it to the measured redshift as if it were a separate effect.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Expansion of the universe](../expansion_of_the_universe.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Cosmological redshift](../cosmological_redshift/cosmological_redshift.md), [Hubble–Lemaître law](../hubble_law/hubble_law.md)

## Sources

- <https://ocw.mit.edu/courses/8-286-the-early-universe-fall-2013/b5efb8ea692fa31dec3e3263f97b2296_MIT8_286F13_q3review.pdf>: Cosmological redshift from the ratio of scale factors
<!-- END GENERATED: links -->
