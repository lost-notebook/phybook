---
tags: [result, derived]
---

# Loaded shelf: sag at the middle

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d = 5 * W * L**3 / (32 * E * b * h**3)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d` | sag at the middle | `m` |
| `W` | total evenly spread load | `N` |
| `L` | distance between the supports | `m` |
| `E` | Young's modulus | `Pa` |
| `b` | depth from front to back | `m` |
| `h` | thickness | `m` |

- **Conditions:** `W >= 0`; `L > 0`; `E > 0`; `b > 0`; `h > 0`
- **Assumes:** small strains, within the elastic range; uniform material with the same properties in every direction; long, slender, straight beam; flat cross-sections stay flat and at right angles to the beam; rectangular shelf; both ends are supported but free to turn; even load between supports; small sag, with shear ignored
- **Doesn't apply to:** safe load limits; sagging over time; shelves with fixed ends; short, deep shelves
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the sag from the shelf's size, material and total load. **Doubling its thickness makes it eight times stiffer.**

## Worked example

A shelf spans 1.0 m, is 0.20 m deep and 0.020 m thick, and carries 200 N. With `E = 1.0 × 10¹⁰ Pa`, it sags by `5 × 200 × 1.0³ / (32 × 1.0 × 10¹⁰ × 0.20 × 0.020³) ≈ 0.0020 m` (made-up values).

## When it works

Use it for a small elastic sag when both ends are **supported but free to turn**. Don't use it for fixed ends. Check the stress and supports separately. Wood and chipboard can keep sagging over time.

## Common mistakes

- Swapping depth and thickness.
- Leaving out the shelf's own weight.
- Using it as a safe load limit.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Loaded shelf](../../loaded_shelf.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Builds on:** [Evenly spread load](../../../../physics/classical_mechanics/statics/uniform_load/uniform_load.md), [Second moment of area of a rectangle](../../../../physics/materials_and_solid_mechanics/bending/rectangle_second_moment/rectangle_second_moment.md), [Sag of a beam with an even load](../../../../physics/materials_and_solid_mechanics/bending/beam_sag_uniform_load/beam_sag_uniform_load.md)
- **Situations:** [Loaded shelf: Carrying an even load](../../situations/loaded_shelf_even_load.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/bdisp.pdf>: Finding how far beams bend
<!-- END GENERATED: links -->
