---
tags: [rule, law]
---

# Kirchhoff's current law

<!-- BEGIN GENERATED: facts -->
**Law**

```text
sum of all currents into a junction = 0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `i_j` | current into the junction through wire j, negative if it flows out | `A` |

- **Assumes:** no charge builds up at the junction
- **Doesn't apply to:** very high frequencies
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Charge doesn't build up at a junction, so the same amount of current flows in and out.

## Worked example

Two wires bring 2.0 A and 1.0 A into a junction (made-up values). The third wire must carry 3.0 A out.

## When it works

It works in ordinary circuits. At very high frequencies, charge can build up for a moment, so you need an electromagnetic field model.

## Common mistakes

- Mixing up the signs for current going in and out.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [Resistors in parallel](../parallel_resistors/parallel_resistors.md)
- **Related:** [Electric current](../electric_current/electric_current.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/10-3-kirchhoffs-rules>: Kirchhoff's junction rule
<!-- END GENERATED: links -->
