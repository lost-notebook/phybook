---
tags: [rule, law]
---

# Second law of thermodynamics

<!-- BEGIN GENERATED: facts -->
**Law**

```text
dS_total >= 0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dS_total` | total entropy change of an isolated system | `J/K` |

- **Assumes:** an isolated system, or an object together with everything it affects
- **Doesn't apply to:** only part of a system, without its surroundings
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The **total** entropy of an isolated system never decreases. It stays the same only in an ideal, reversible change. This is why heat doesn't flow from cold to hot on its own.

## Worked example

A hot object at 400 K gives 400 J to surroundings at 300 K, and both are large enough to stay at the same temperature (made-up values). The total change is `−400 / 400 + 400 / 300 ≈ +0.33 J/K`, so this can happen.

## When it works

Include **everything** that changes. One object's entropy can go down if another's goes up by at least as much. For systems with only a few particles, brief decreases can happen by chance.

## Common mistakes

- Saying an object's entropy can never go down. A freezer lowers the entropy of water, but raises the total.
- Leaving out the surroundings.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Laws of thermodynamics](../laws_of_thermodynamics.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Used to derive:** [Carnot limit on efficiency](../../heat_engines/carnot_limit/carnot_limit.md), [Carnot limit for a refrigerator](../../heat_engines/refrigerator_limit/refrigerator_limit.md)
- **Related:** [Entropy change at constant temperature](../../entropy/entropy_change/entropy_change.md)
- **Situations:** [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-6-entropy>: The second law in terms of entropy
<!-- END GENERATED: links -->
