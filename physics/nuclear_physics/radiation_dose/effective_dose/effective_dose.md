---
tags: [rule, definition]
---

# Effective dose

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
E = sum of w_j * H_j over all tissues j
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E` | effective dose | `Sv` |
| `w_j` | tissue weighting factor for tissue j | none |
| `H_j` | equivalent dose to tissue j | `Sv` |

- **Conditions:** `w_j >= 0`; `H_j >= 0`
- **Assumes:** all weighting factors come from the same standard; all tissues required by the standard are included
- **Doesn't apply to:** personal medical decisions; injuries from very high doses
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Effective dose combines doses to different tissues into one value for planning **radiation protection**. Its factors are averages for groups of people, so it doesn't show one person's exact risk. Standards differ in how they work out each tissue's dose.

## Worked example

If one tissue has a factor of 0.12 and receives 0.010 Sv, with no dose elsewhere, this simplified example gives `0.12 × 0.010 = 0.0012` Sv (made-up dose).

## When it works

Use the current standard and its full list of tissues. Don't use it for personal medical decisions or injuries from very high doses.

## Common mistakes

- Treating it as the dose to one organ.
- Using it to work out one person's cancer risk.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Radiation dose](../radiation_dose.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Related:** [Equivalent dose](../equivalent_dose/equivalent_dose.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20070010704/downloads/20070010704.pdf>: Equation 11: effective dose as a weighted sum of organ dose equivalents
- <https://ntrs.nasa.gov/api/citations/20170000821/downloads/20170000821.pdf>: Equivalent dose in radiation protection
<!-- END GENERATED: links -->
