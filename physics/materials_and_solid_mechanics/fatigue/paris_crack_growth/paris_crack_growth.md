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
- **Assumes:** steady crack growth; material, load ratio and surroundings match the tests
- **Doesn't apply to:** very small cracks; growth just before failure; safety decisions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A crack can grow a little with every cycle. Its growth rate often depends strongly on the change in **stress intensity**, which depends on stress and crack length.

## Worked example

If `m_p = 3.0`, doubling the change in stress intensity makes the crack grow `2^3.0 = 8` times faster (made-up value).

## When it works

Use it only for the steady part of crack growth. Very small cracks and cracks close to failure behave differently. `C_p` works only with the units used to measure it. **Don't use this alone for safety decisions.**

## Common mistakes

- Using `C_p` with different units.
- Using it until the part breaks.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fatigue](../fatigue.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md), [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Related:** [Griffith's fracture stress](../../fracture/griffith_fracture/griffith_fracture.md), [Fatigue life (Basquin)](../basquin_fatigue/basquin_fatigue.md)
- **Situations:** [Paper clip: Being bent back and forth](../../../../objects/paper_clip/situations/paper_clip_bending.md)
- **Objects:** [Paper clip](../../../../objects/paper_clip/paper_clip.md)

## Sources

- <https://ocw.mit.edu/courses/16-01-unified-engineering-i-ii-iii-iv-fall-2005-spring-2006/f46ab73b31f6a4622ba62ab4e5366e95_gm19_20notes2.pdf>: Fatigue crack growth
<!-- END GENERATED: links -->
