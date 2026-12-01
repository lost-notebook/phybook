---
tags: [rule, derived]
---

# Evenly spread load

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F = w * L
x_F = L / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | total load | `N` |
| `w` | load on each metre | `N/m` |
| `L` | length of the load | `m` |
| `x_F` | distance from the start of the load to where the total acts | `m` |

- **Conditions:** `w > 0`; `L > 0`
- **Assumes:** the same load on every metre; used to balance forces and torques on a rigid object
- **Doesn't apply to:** bending inside the loaded part
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

For force and torque balances, replace an evenly spread load with one total force at its middle. Lean uses integrals to add up the load and its torque.

## Worked example

A load of 100 N/m covers 2.0 m (made-up values). It acts like `100 × 2.0 = 200 N` at the middle, 1.0 m from either end of the load.

## When it works

Use it to work out support forces. **Don't use it to find bending inside the loaded part**, because the load is still spread out there.

## Common mistakes

- Putting the force at the middle of the beam when only part of the beam is loaded.
- Using the single force to work out stress under the load.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Statics](../statics.md)
- **Fields:** [Statics](../../../../fields/field_statics.md), [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)
- **Used in results:** [Loaded shelf: sag at the middle](../../../../objects/loaded_shelf/results/loaded_shelf_sag/loaded_shelf_sag.md)
- **Situations:** [Ladder against a wall: At rest](../../../../objects/ladder/situations/ladder_at_rest.md), [Loaded shelf: Carrying an even load](../../../../objects/loaded_shelf/situations/loaded_shelf_even_load.md)
- **Objects:** [Ladder against a wall](../../../../objects/ladder/ladder.md), [Loaded shelf](../../../../objects/loaded_shelf/loaded_shelf.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/12-2-examples-of-static-equilibrium>: Weight of a uniform beam acting at its middle
<!-- END GENERATED: links -->
