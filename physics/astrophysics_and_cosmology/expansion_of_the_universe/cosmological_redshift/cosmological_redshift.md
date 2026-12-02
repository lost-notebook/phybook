---
tags: [rule, definition]
---

# Cosmological redshift

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
z = (lam_o - lam_e) / lam_e
```

| Symbol | Meaning | Unit |
|---|---|---|
| `z` | redshift | none |
| `lam_o` | observed wavelength | `m` |
| `lam_e` | wavelength when sent out | `m` |

- **Conditions:** `lam_o > 0`; `lam_e > 0`
- **Assumes:** same spectral feature is compared
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Redshift compares a light wave's observed length with its length when sent out. For very distant galaxies, cosmic expansion usually causes most of it. A **negative** value means the wavelength got shorter.

## Worked example

A line changes from 500 nm to 550 nm (made-up values). So `z = (550 − 500) / 500 = 0.10`.

## When it works

Movement and gravity can also cause redshift. Turning a large redshift into distance needs a model of the universe's expansion.

## Common mistakes

- Assuming all redshift comes from cosmic expansion.
- Treating a large redshift as ordinary speed divided by the speed of light.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Expansion of the universe](../expansion_of_the_universe.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Hubble–Lemaître law](../hubble_law/hubble_law.md), [Doppler effect for sound](../../../waves_and_acoustics/doppler_effect/doppler_shift/doppler_shift.md), [Past temperature of the cosmic background](../../early_universe/background_temperature/background_temperature.md), [Redshift from the expansion of space](../scale_factor_redshift/scale_factor_redshift.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/11-6-the-big-bang>: Redshift and the expanding universe
<!-- END GENERATED: links -->
