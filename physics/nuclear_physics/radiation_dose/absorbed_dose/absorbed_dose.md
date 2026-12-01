---
tags: [rule, definition]
---

# Absorbed dose

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
D_a = E_a / m
```

| Symbol | Meaning | Unit |
|---|---|---|
| `D_a` | absorbed dose | `Gy` |
| `E_a` | radiation energy absorbed | `J` |
| `m` | mass that absorbs it | `kg` |

- **Conditions:** `E_a >= 0`; `m > 0`
- **Assumes:** average over the chosen mass
- **Doesn't apply to:** medical or safety decisions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Absorbed dose is the radiation energy absorbed by each kilogram. One gray (Gy) is one joule per kilogram.

## Worked example

A 70 kg body absorbs 0.14 J (made-up values). Its average dose is `0.14 / 70 = 0.0020 Gy`.

## When it works

Different parts of the body can have very different doses. Absorbed dose alone doesn't show the risk of harm. **This isn't medical or safety advice.**

## Common mistakes

- Treating average body dose as every organ's dose.
- Mixing up grays and sieverts.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Radiation dose](../radiation_dose.md)
- **Fields:** [Radiation Physics](../../../../fields/field_radiation_physics.md)
- **Related:** [Equivalent dose](../equivalent_dose/equivalent_dose.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20170000821/downloads/20170000821.pdf>: Absorbed dose and how it is used in radiation protection
- <https://openstax.org/books/university-physics-volume-3/pages/10-7-medical-applications-and-biological-effects-of-nuclear-radiation>: Absorbed radiation dose
<!-- END GENERATED: links -->
