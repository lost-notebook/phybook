---
tags: [rule, definition]
---

# Equivalent dose

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
H_T = w_R * D_T
```

| Symbol | Meaning | Unit |
|---|---|---|
| `H_T` | equivalent dose to a tissue | `Sv` |
| `w_R` | radiation weighting factor | none |
| `D_T` | average absorbed dose in the tissue | `Gy` |

- **Conditions:** `w_R > 0`; `D_T >= 0`
- **Assumes:** one type and energy range of radiation; weighting factor comes from the standard being used
- **Doesn't apply to:** medical diagnosis or high-dose injuries
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This allows for how different kinds of radiation may raise the chance of long-term effects. It's used for **radiation protection**, not for diagnosing an injury.

## Worked example

For X-rays, where `w_R = 1`, an absorbed dose of 0.0020 Gy gives `1 × 0.0020 = 0.0020` Sv.

## When it works

If there are several kinds of radiation, add the result for each. Use current official weighting factors. Don't use it to judge injuries from very high doses.

## Common mistakes

- Using a weighting factor from another standard.
- Using it to diagnose radiation injury.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Radiation dose](../radiation_dose.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Related:** [Absorbed dose](../absorbed_dose/absorbed_dose.md), [Effective dose](../effective_dose/effective_dose.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20170000821/downloads/20170000821.pdf>: Equivalent dose and radiation weighting factors
<!-- END GENERATED: links -->
