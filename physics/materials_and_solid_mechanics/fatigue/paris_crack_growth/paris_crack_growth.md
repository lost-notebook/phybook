---
tags: [rule, experimental]
---

# Paris's law for crack growth

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
da_dN = C_p * dK**m_p
```

| Symbol | Meaning | Unit |
|---|---|---|
| `da_dN` | crack growth per cycle | `m` |
| `C_p` | measured constant; its units depend on m_p | `varies` |
| `dK` | change in stress intensity during each cycle | `Pa*m^0.5` |
| `m_p` | measured exponent | none |

- **Conditions:** `C_p > 0`; `dK > 0`; `m_p > 0`
- **Assumes:** steady crack growth; material, load ratio and surroundings match the tests; the yielded zone at the crack tip is small compared with the crack and the part's relevant dimensions (small-scale yielding)
- **Doesn't apply to:** cycles that squeeze the crack, unless dK is calculated the same way as it was for C_p; very small cracks; growth just before failure; safety decisions; large-scale yielding
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A crack can grow a little with every cycle. Its growth rate often depends strongly on the change in **stress intensity**, which depends on stress and crack length.

## Worked example

If `m_p = 3.0`, doubling the change in stress intensity makes the crack grow `2^3.0 = 8` times faster (made-up value).

## When it works

Use it only for the steady part of crack growth, when the yielded zone at the crack tip is **small** compared with the crack and the part's relevant dimensions. Very small cracks and cracks close to failure behave differently. `C_p` works only with the units used to measure it. **Don't use this alone for safety decisions.**

Leave out cycles that **squeeze the crack**, unless you calculate `dK` the same way as it was for `C_p`. For example, the MIT notes set the minimum stress intensity to 0 when the minimum stress is zero or below. Use that method only if `C_p` was measured that way.

## Common mistakes

- Using `C_p` with different units.
- Calculating `dK` differently from the tests used to find `C_p`.
- Using it until the part breaks.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fatigue](../fatigue.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md), [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Related:** [Griffith's fracture stress](../../fracture/griffith_fracture/griffith_fracture.md), [Fatigue life (Basquin)](../basquin_fatigue/basquin_fatigue.md)

## Sources

- <https://ocw.mit.edu/courses/16-01-unified-engineering-i-ii-iii-iv-fall-2005-spring-2006/f46ab73b31f6a4622ba62ab4e5366e95_gm19_20notes2.pdf>: Fatigue crack growth (page 7), and one way to find K_min when the minimum stress is zero or below (page 9)
- <https://ntrs.nasa.gov/api/citations/19990063917/downloads/19990063917.pdf>: Small-scale yielding, and its link to Paris's law (page 30 of the PDF)
<!-- END GENERATED: links -->
