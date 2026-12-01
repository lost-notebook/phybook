---
tags: [rule, derived]
---

# Moment of inertia of a solid disk

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
I = M * R**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | moment of inertia about the axis through the disk's centre | `kg*m^2` |
| `M` | mass of the disk | `kg` |
| `R` | radius of the disk | `m` |

- **Conditions:** `M > 0`; `R > 0`
- **Assumes:** uniform solid disk or cylinder; axis through its centre, at right angles to its face
- **Doesn't apply to:** rings and hollow wheels; other axes
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is for a uniform solid disk spinning like a wheel. Lean proves it by adding up thin rings, using an integral. A ring at radius `r` has mass `σ 2πr dr`, where `σ` is the mass per unit area.

## Worked example

A uniform 2.0 kg disk has a radius of 0.10 m (made-up values). Its moment of inertia is `2.0 × 0.10² / 2 = 0.010 kg·m²`.

## When it works

Use it for a uniform solid disk or cylinder about its central axis. A bicycle wheel has most of its mass near the rim, so its moment of inertia is closer to `MR²`.

## Common mistakes

- Using it for a ring or a wheel with a heavy rim.
- Using it for a different axis.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Related:** [Moment of inertia](../moment_of_inertia/moment_of_inertia.md), [Twisting a round shaft](../../../materials_and_solid_mechanics/torsion/shaft_torsion/shaft_torsion.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-5-calculating-moments-of-inertia>: Moment of inertia of a uniform disk, worked out with an integral
<!-- END GENERATED: links -->
