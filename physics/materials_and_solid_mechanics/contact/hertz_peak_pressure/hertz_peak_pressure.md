---
tags: [rule, derived]
---

# Highest pressure in a round Hertz contact

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
p_max = 3 * F / (2 * pi * a**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p_max` | highest contact pressure | `Pa` |
| `F` | force pressing the surfaces together | `N` |
| `a` | radius of the contact area | `m` |

- **Conditions:** `F > 0`; `a > 0`
- **Assumes:** smooth, elastic surfaces with a round contact area; contact area is small compared with the curves of both surfaces; no friction or sticking between the surfaces; materials don't yield
- **Doesn't apply to:** permanent bending or denting; long, narrow contacts
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Where two curved surfaces touch, such as a ball bearing and its track, pressure is highest in the middle and falls to zero at the edge. **The highest pressure is 1.5 times the average.**

Lean starts with Hertz's pressure pattern, `p = p_max √(1 − r²/a²)`, and uses an integral to add up the force.

## Worked example

A 100 N force acts on a contact with a radius of 0.00020 m (made-up values). The highest pressure is `3 × 100 / (2π × 0.00020²) ≈ 1.2 × 10⁹ Pa`.

## When it works

You need to know the contact radius. Phybook doesn't have a rule for it yet. Don't use this if the surfaces bend permanently. Long, narrow contacts, such as those in roller bearings, need another formula.

## Common mistakes

- Using force divided by area, which gives the average pressure.
- Using the ball's radius instead of the contact radius.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Contact](../contact.md)
- **Fields:** [Tribology](../../../../fields/field_tribology.md)
- **Related:** [Pressure](../../../fluid_dynamics/pressure/fluid_pressure/fluid_pressure.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19810023007/downloads/19810023007.pdf>: Equations 3.5 and 3.6 on pages 6–7: Hertz's pressure pattern and highest pressure, with his assumptions
<!-- END GENERATED: links -->
