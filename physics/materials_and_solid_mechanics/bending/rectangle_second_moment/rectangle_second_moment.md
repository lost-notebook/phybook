---
tags: [rule, derived]
---

# Second moment of area of a rectangle

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
I = b * h**3 / 12
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | second moment of area | `m^4` |
| `b` | width, along the bending axis | `m` |
| `h` | height, at right angles to the bending axis | `m` |

- **Conditions:** `b > 0`; `h > 0`
- **Assumes:** solid rectangle; bending axis passes through its centre
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This measures how well a beam's shape resists bending. **Height matters most**: doubling it makes a beam eight times stiffer. That's why a plank bends less when stood on its edge. Lean adds up `y²` over the shape with an integral.

## Worked example

A beam is 0.20 m wide and 0.020 m high. So `I = 0.20 × 0.020³ / 12 ≈ 1.3 × 10⁻⁷ m⁴` (made-up values).

## When it works

Use it only about an axis through the rectangle's centre. Hollow shapes and I-beams need another calculation.

## Common mistakes

- Swapping width and height.
- Mixing it up with the moment of inertia of a spinning object, which is measured in kg·m².

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Bending](../bending.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Used in results:** [Loaded shelf: sag at the middle](../../../../objects/loaded_shelf/results/loaded_shelf_sag/loaded_shelf_sag.md)
- **Related:** [Sag of a beam with a central load](../beam_sag_point_load/beam_sag_point_load.md), [Sag of a beam with an even load](../beam_sag_uniform_load/beam_sag_uniform_load.md), [Bending stress](../bending_stress/bending_stress.md)
- **Situations:** [Loaded shelf: Carrying an even load](../../../../objects/loaded_shelf/situations/loaded_shelf_even_load.md)
- **Objects:** [Loaded shelf](../../../../objects/loaded_shelf/loaded_shelf.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/bstress.pdf>: Second moment of area and bending stress
<!-- END GENERATED: links -->
