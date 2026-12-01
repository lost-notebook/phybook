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
- **Assumes:** round wire that starts straight; small rotations and strains; even bend; centre of the wire keeps its length
- **Doesn't apply to:** large bends, including large permanent bends
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the greatest stretch, at the outside of the bend. A thicker wire or a sharper bend has more strain.

## Worked example

A straight part of the wire is 1.0 mm thick. It's bent to a radius of 0.50 m, measured to its centre. The strain is `0.0010 / (2 × 0.50) = 0.0010`, or 0.10%. Over a bent length of 0.050 m, it turns by only `0.050 / 0.50 = 0.10 rad` (made-up values).

## When it works

Use it only for a **small bend** in a straight part of the wire. Don't use it for the paper clip's existing curves, or for the large bends that permanently change its shape. Phybook doesn't have a rule for strain in large bends yet.

## Common mistakes

- Measuring the radius to the inside of the bend.
- Using it for the large bends that break a paper clip.
- Using Young's modulus to find stress after the wire yields.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Paper clip](../../paper_clip.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md)
- **Builds on:** [Bending strain](../../../../physics/materials_and_solid_mechanics/bending/bending_strain/bending_strain.md)
- **Situations:** [Paper clip: Being bent back and forth](../../situations/paper_clip_bending.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/bstress.pdf>: Strain and curvature in a bent beam with small rotations (pages 1–2)
<!-- END GENERATED: links -->
