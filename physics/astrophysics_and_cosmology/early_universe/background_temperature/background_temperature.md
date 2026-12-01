---
tags: [rule, derived]
---

# Past temperature of the cosmic background

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T = T_0 * (1 + z)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | radiation temperature then | `K` |
| `T_0` | radiation temperature now, about 2.73 K | `K` |
| `z` | cosmological redshift | none |

- **Conditions:** `T_0 > 0`; `z > -1`
- **Assumes:** radiation expands freely after it last scattered strongly; universe is nearly the same in every direction; redshift is caused by cosmic expansion
- **Doesn't apply to:** times when particles were still heating the radiation
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As the universe expands, background radiation wavelengths grow and its temperature falls. Let `a` describe the universe's scale. Lean combines `T a = T₀ a₀` with `1 + z = a₀/a`.

## Worked example

At a redshift of 1100, the temperature was about `2.73 × (1 + 1100) ≈ 3000 K`.

## When it works

It works after the radiation stopped interacting strongly with matter. Earlier, energy from particles could change how temperature fell, so you need more detail.

## Common mistakes

- Using a galaxy's local motion as the redshift.
- Using it for any time in the early universe.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Early universe](../early_universe.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Cosmological redshift](../../expansion_of_the_universe/cosmological_redshift/cosmological_redshift.md), [Wien's displacement law](../../../thermodynamics_and_heat_transfer/thermal_radiation/wien_law/wien_law.md)

## Sources

- <https://ocw.mit.edu/courses/8-286-the-early-universe-fall-2013/3747051d1048b4df855d7574a3a8360c_PK1KNojfvMQ.pdf>: Radiation temperature falls as the universe expands
- <https://openstax.org/books/astronomy-2e/pages/29-4-the-cosmic-microwave-background>: The cosmic microwave background and its temperature
<!-- END GENERATED: links -->
