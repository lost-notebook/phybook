---
tags: [rule, experimental]
---

# Fatigue life (Basquin)

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
sigma_a * N_f**b = C_1
```

| Symbol | Meaning | Unit |
|---|---|---|
| `sigma_a` | size of the repeated stress, from the middle to its peak | `Pa` |
| `N_f` | number of cycles before failure | none |
| `b` | measured constant | none |
| `C_1` | measured constant | `Pa` |

- **Conditions:** `sigma_a > 0`; `N_f > 0`; `b > 0`; `C_1 > 0`
- **Assumes:** many cycles with mostly elastic strain; no average stress, or it's handled separately; constants match the material, surface and surroundings
- **Doesn't apply to:** large permanent strains; safety decisions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Repeated loading can break a part even when each load is **well below its normal strength**. A higher stress means a shorter life.

## Worked example

With `b = 0.10`, reducing stress to 80% increases life by `(1 / 0.80)^(1 / 0.10) ≈ 9.3` times (made-up value).

## When it works

Fatigue life varies a lot, even between similar parts. Scratches, corrosion and welds can shorten it. Use the constants from one source together, because formulas differ. **Never use this alone to decide whether a part is safe.**

## Common mistakes

- Using it for large permanent strains.
- Mixing constants from different versions of the formula.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fatigue](../fatigue.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md), [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Related:** [Paris's law for crack growth](../paris_crack_growth/paris_crack_growth.md)

## Sources

- <https://ocw.mit.edu/courses/16-01-unified-engineering-i-ii-iii-iv-fall-2005-spring-2006/f46ab73b31f6a4622ba62ab4e5366e95_gm19_20notes2.pdf>: Basquin's law for many stress cycles
<!-- END GENERATED: links -->
