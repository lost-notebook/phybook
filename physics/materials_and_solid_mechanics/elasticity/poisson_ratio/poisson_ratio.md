---
tags: [rule, definition]
---

# Poisson's ratio

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
nu = -eps_t / eps_l
```

| Symbol | Meaning | Unit |
|---|---|---|
| `nu` | Poisson's ratio | none |
| `eps_t` | sideways strain | none |
| `eps_l` | strain along the force | none |

- **Conditions:** `eps_l != 0`
- **Assumes:** pulled or squashed in one direction only; small elastic strains
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Most materials get thinner when stretched. Poisson's ratio compares the sideways and lengthwise strains. It's about 0.3 for many metals.

## Worked example

A strain of 0.0010 along a rod comes with a sideways strain of −0.00030 (made-up values). So `ν = 0.00030 / 0.0010 = 0.30`.

## When it works

Use it for small elastic changes when force acts in one direction. Some special materials have a negative ratio.

## Common mistakes

- Dropping the minus sign.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Elasticity](../elasticity.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/pv.pdf>: The Poisson effect and the definition of Poisson's ratio
<!-- END GENERATED: links -->
