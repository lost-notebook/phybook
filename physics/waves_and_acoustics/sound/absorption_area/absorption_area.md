---
tags: [rule, definition]
---

# Sound absorption area

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
A = sum of a_j * S_j over all surfaces j
```

| Symbol | Meaning | Unit |
|---|---|---|
| `A` | total absorption area | `m^2` |
| `a_j` | measured absorption coefficient of surface j | none |
| `S_j` | area of surface j | `m^2` |

- **Conditions:** `a_j >= 0`; `S_j >= 0`
- **Assumes:** all coefficients are for the same range of frequencies
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Each surface absorbs sound like a smaller, perfectly absorbing area. Add them all up to find the total. Soft materials usually absorb more than hard ones, especially at high frequencies.

## Worked example

A room has 50 m² with a coefficient of 0.10 and 20 m² with 0.60 (made-up values). Its absorption area is `50 × 0.10 + 20 × 0.60 = 17 m²`.

## When it works

Include people and furniture. Measured coefficients can be greater than 1 because of how they're tested. They also change with frequency.

## Common mistakes

- Using one coefficient for all frequencies.
- Leaving out people and furniture.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Sound](../sound.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md)
- **Related:** [Sabine's reverberation formula](../sabine_reverberation/sabine_reverberation.md)
- **Situations:** [Loudspeaker: Playing in an open space](../../../../objects/loudspeaker/situations/loudspeaker_open_space.md)
- **Objects:** [Loudspeaker](../../../../objects/loudspeaker/loudspeaker.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20150023091/downloads/20150023091.pdf>: Equations 2 and 3: absorption area and average absorption coefficient
<!-- END GENERATED: links -->
