---
tags: [rule, law]
---

# First law of thermodynamics

<!-- BEGIN GENERATED: facts -->
**Law**

```text
dU = Q - W
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dU` | change in internal energy | `J` |
| `Q` | heat added to the system | `J` |
| `W` | work done by the system | `J` |

- **Assumes:** no material enters or leaves; changes in the system's overall movement and height can be ignored
- **Doesn't apply to:** systems that material enters or leaves
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Energy isn't created or destroyed. Heat added to a system increases its internal energy, while work **done by** the system reduces it.

## Worked example

A gas takes in 500 J of heat and does 200 J of work on a piston (made-up values). Its internal energy rises by `500 − 200 = 300 J`.

## When it works

Use it for a system that no material enters or leaves. Here, `Q` is positive when heat goes **in**, and `W` is positive when the system does work.

## Common mistakes

- Mixing sign conventions. Some books use `W` for work done **on** the system and write `ΔU = Q + W`.
- Thinking heat is stored in an object. Objects have internal energy, and heat is energy being transferred.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Laws of thermodynamics](../laws_of_thermodynamics.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Used to derive:** [Heat engine energy balance](../../heat_engines/heat_engine_balance/heat_engine_balance.md), [Refrigerator energy balance](../../heat_engines/refrigerator_balance/refrigerator_balance.md)
- **Related:** [Cooling of rising dry air](../../../earth_and_environmental_physics/atmosphere/dry_lapse_rate/dry_lapse_rate.md), [Ideal gas with no heat transfer](../../gases/adiabatic_process/adiabatic_process.md), [Work by a gas at constant temperature](../../gases/isothermal_work/isothermal_work.md)
- **Situations:** [Refrigerator: Running steadily](../../../../objects/refrigerator/situations/refrigerator_running.md)
- **Objects:** [Refrigerator](../../../../objects/refrigerator/refrigerator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/3-3-first-law-of-thermodynamics>: The first law, and its sign conventions
<!-- END GENERATED: links -->
