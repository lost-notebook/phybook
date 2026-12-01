---
tags: [rule, definition]
---

# Lubrication film parameter

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Lambda = h_min / sqrt(s_a**2 + s_b**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Lambda` | film parameter | none |
| `h_min` | smallest oil film thickness | `m` |
| `s_a` | RMS roughness of surface a | `m` |
| `s_b` | RMS roughness of surface b | `m` |

- **Conditions:** `h_min >= 0`; `s_a > 0`; `s_b > 0`
- **Assumes:** both roughness values are measured in the same way
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This compares the oil film's thickness with how rough the surfaces are. A large value means the oil keeps the surfaces apart. A small value means their rough peaks can touch, causing more wear.

## Worked example

The smallest film thickness is 1.0 µm, and the two surfaces have roughnesses of 0.30 and 0.40 µm (made-up values). So `Λ = 1.0 / √(0.30² + 0.40²) = 2.0`.

## When it works

The values that separate types of lubrication depend on the surfaces and type of contact. Use guidelines from the same source and field.

## Common mistakes

- Mixing RMS and average roughness values.
- Treating one guideline value as exact for every bearing.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Wear and lubrication](../wear_and_lubrication.md)
- **Fields:** [Tribology](../../../../fields/field_tribology.md)
- **Related:** [Bearing friction (Petrov)](../petrov_bearing_torque/petrov_bearing_torque.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19910021217/downloads/19910021217.pdf>: The film parameter and lubrication regimes
<!-- END GENERATED: links -->
