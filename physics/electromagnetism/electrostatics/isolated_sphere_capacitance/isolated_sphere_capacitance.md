---
tags: [rule, derived]
---

# Capacitance of an isolated sphere

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
C = 4 * pi * eps * R
```

| Symbol | Meaning | Unit |
|---|---|---|
| `C` | capacitance | `F` |
| `eps` | permittivity of the material around the sphere | `F/m` |
| `R` | radius of the sphere | `m` |

- **Conditions:** `eps > 0`; `R > 0`
- **Assumes:** conducting sphere far from everything else; voltage measured from very far away; the material around it is the same everywhere
- **Doesn't apply to:** spheres close to other conductors
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Even a single conducting ball can store charge. Its capacitance grows with its size. For a tiny particle, the capacitance is so small that **adding just one electron** noticeably raises its voltage, which matters in nanoscale electronics.

## Worked example

A made-up sphere with a radius of `1.0 × 10⁻⁹ m` in empty space has `C = 4π × 8.85 × 10⁻¹² × 1.0 × 10⁻⁹ = 1.1 × 10⁻¹⁹ F`.

## When it works

Use it for a sphere far from other conductors. A nearby conductor or ground plane raises the capacitance.

## Common mistakes

- Using the diameter instead of the radius.
- Using it when other conductors are close.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electrostatics](../electrostatics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Nanoscience](../../../../fields/field_nanoscience.md)
- **Builds on:** [Capacitance](../capacitance/capacitance.md)
- **Related:** [Electric field of a point charge](../point_charge_field/point_charge_field.md)

## Sources

- <https://ocw.mit.edu/courses/6-701-introduction-to-nanoelectronics-spring-2010/mit6_701_s10_coursetextbook.pdf>: Voltage of a charged sphere, and its capacitance
<!-- END GENERATED: links -->
