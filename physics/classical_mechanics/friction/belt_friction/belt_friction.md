---
tags: [rule, derived]
---

# Rope or belt around a drum

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T_2 = T_1 * exp(mu * phi)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T_2` | larger tension, just before it slips | `N` |
| `T_1` | smaller tension | `N` |
| `mu` | coefficient of static friction | none |
| `phi` | angle in contact with the drum | `rad` |

- **Conditions:** `T_1 > 0`; `mu >= 0`; `phi >= 0`
- **Assumes:** about to slip; light, thin, flexible rope or belt; still, round drum; constant coefficient of friction
- **Doesn't apply to:** climbing, rescue or lifting safety; thick or stiff ropes; fast belts
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Each small part of a rope adds a little friction, so **the effect grows quickly with each wrap**. Lean starts with the balance for one small part, `dT = μ T dφ`, and uses calculus to add up its effect.

## Worked example

A rope wraps once around a post, so `φ = 2π`, and `μ = 0.30` (made-up values). With 10 N on one end, the other can be pulled with up to `10 × e^(0.30 × 6.283) ≈ 66 N` before the rope slips.

## When it works

It gives the **greatest** tension before slipping, so the actual tension can be lower. The drum's radius doesn't matter in this ideal model. Stiff or stretchy ropes and fast belts need more detail. **Don't use this for climbing, rescue or lifting safety.**

## Common mistakes

- Using degrees or the number of turns instead of radians.
- Swapping the two tensions.
- Assuming the rope is always about to slip.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Friction](../friction.md)
- **Fields:** [Tribology](../../../../fields/field_tribology.md)
- **Related:** [Maximum static friction](../static_friction_limit/static_friction_limit.md)

## Sources

- <https://ocw.mit.edu/courses/8-01sc-classical-mechanics-fall-2016/mit8_01scs22_chapter8.pdf>: The full calculation for a rope about to slip on a fixed drum, with the angle in radians (Example 8.11, pages 46–49). T_A is the larger tension and T_B is the smaller one
<!-- END GENERATED: links -->
