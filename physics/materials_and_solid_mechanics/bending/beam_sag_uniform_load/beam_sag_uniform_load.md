---
tags: [rule, derived]
---

# Sag of a beam with an even load

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d = 5 * w * L**4 / (384 * E * I)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d` | sag at the middle | `m` |
| `w` | load on each metre | `N/m` |
| `L` | distance between the supports | `m` |
| `E` | Young's modulus | `Pa` |
| `I` | second moment of area | `m^4` |

- **Conditions:** `L > 0`; `E > 0`; `I > 0`
- **Assumes:** small strains, within the elastic range; uniform material with the same properties in every direction; long, slender, straight beam; flat cross-sections stay flat and at right angles to the beam; both ends are supported but free to turn; the same load on every metre; small sag, with shear ignored
- **Doesn't apply to:** fixed ends or a beam supported at only one end; short, deep beams
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A longer beam sags **much more**, while a stiffer or taller beam sags less. Lean uses the **moment-area method**. Over half of the beam, it adds up the bending moment times the distance from the support, divided by `EI`, with an integral.

## Worked example

A 1.0 m shelf carries 200 N/m, with `E = 1.0 × 10¹⁰ Pa` and `I = 1.3 × 10⁻⁷ m⁴` (made-up values). It sags by `5 × 200 × 1.0⁴ / (384 × 1.0 × 10¹⁰ × 1.3 × 10⁻⁷) ≈ 0.0020 m`.

## When it works

Use it when both ends can turn freely. Fixed ends sag less. Short, deep beams also sag because of shear. Wood and plastic can slowly sag more over time.

## Common mistakes

- Using the beam's whole length instead of the distance between its supports.
- Using it for a beam supported at only one end.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Bending](../bending.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Used in results:** [Loaded shelf: sag at the middle](../../../../objects/loaded_shelf/results/loaded_shelf_sag/loaded_shelf_sag.md)
- **Related:** [Bending stress](../bending_stress/bending_stress.md), [Second moment of area of a rectangle](../rectangle_second_moment/rectangle_second_moment.md)
- **Situations:** [Loaded shelf: Carrying an even load](../../../../objects/loaded_shelf/situations/loaded_shelf_even_load.md)
- **Objects:** [Loaded shelf](../../../../objects/loaded_shelf/loaded_shelf.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/bdisp.pdf>: Finding how far beams bend
<!-- END GENERATED: links -->
