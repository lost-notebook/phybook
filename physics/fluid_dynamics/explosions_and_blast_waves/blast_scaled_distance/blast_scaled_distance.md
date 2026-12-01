---
tags: [rule, definition]
---

# Scaled distance for blast safety

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Z = R / W**(1/3)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Z` | scaled distance | `m/kg^(1/3)` |
| `R` | distance from the blast | `m` |
| `W` | equivalent reference mass, as defined by the data | `kg` |

- **Conditions:** `R > 0`; `W > 0`
- **Assumes:** blast data is for a similar kind of source, shape and surroundings
- **Doesn't apply to:** choosing a safe distance; different surroundings or types of source
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Scaled distance lets safety experts compare measurements from blasts of different sizes. If conditions are similar, the same scaled distance has similar **peak pressure**. This page covers only blast effects and safety.

## Worked example

At 20 m, with an equivalent reference mass of 8.0 kg, the scaled distance is `20 / 8.0^(1/3) = 10` m/kg^(1/3) (made-up values).

## When it works

Compare only similar situations. Walls and the ground can reflect and strengthen a blast. Gas containers may behave very differently from reference tests. **Never use this to choose a safe distance.** Use official safety guidance and qualified experts.

## Common mistakes

- Treating one scaled distance as safe in every situation.
- Mixing metres and kilograms with data in feet and pounds.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Explosions and blast waves](../explosions_and_blast_waves.md)
- **Fields:** [Explosion Physics](../../../../fields/field_explosion_physics.md)
- **Related:** [Radius of a strong blast wave (Sedov–Taylor)](../strong_blast_radius/strong_blast_radius.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19770018296/downloads/19770018296.pdf>: Scaled distance for comparing blast measurements
<!-- END GENERATED: links -->
