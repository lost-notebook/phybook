---
tags: [result, derived]
---

# Paper clip: strain at the outside of the bend

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
eps = d_w / (2 * R_b)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `eps` | strain at the outside of the bend | none |
| `d_w` | wire diameter | `m` |
| `R_b` | radius of the bend, measured to the centre of the wire | `m` |

- **Conditions:** `d_w > 0`; `R_b > 0`; `d_w < 2*R_b`
- **Assumes:** round wire; even bend; centre of the wire keeps its length
- **Doesn't apply to:** very sharp bends
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the greatest stretch, at the outside of the bend. A thicker wire or a sharper bend has more strain.

## Worked example

A 1.0 mm wire is bent to a radius of 5.0 mm, measured to its centre. The strain is `0.0010 / (2 × 0.0050) = 0.10`, or 10% (made-up values).

## When it works

It comes from the wire's shape, so it also works after the wire starts to bend permanently. In very sharp bends, the layer that keeps its length can move away from the centre.

## Common mistakes

- Measuring the radius to the inside of the bend.
- Using Young's modulus to find stress after the wire yields.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Paper clip](../../paper_clip.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md)
- **Builds on:** [Bending strain](../../../../physics/materials_and_solid_mechanics/bending/bending_strain/bending_strain.md)
- **Situations:** [Paper clip: Being bent back and forth](../../situations/paper_clip_bending.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/bstress.pdf>: Strain and curvature in a bent beam
<!-- END GENERATED: links -->
