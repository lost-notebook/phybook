---
tags: [rule, definition]
---

# Heat engine efficiency

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
e = W / Q_h
```

| Symbol | Meaning | Unit |
|---|---|---|
| `e` | efficiency, where 1 is 100% | none |
| `W` | work done by the engine in one cycle | `J` |
| `Q_h` | heat taken from the hot source in one cycle | `J` |

- **Conditions:** `Q_h > 0`
- **Assumes:** complete cycle
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Efficiency is the fraction of the heat taken in that becomes work.

## Worked example

An engine takes in 1000 J and does 300 J of work (made-up values). Its efficiency is `300 / 1000 = 0.30`, or 30%.

## When it works

Use work and heat from the same complete cycles. When comparing engines, check what each figure includes, such as friction or unburned fuel.

## Common mistakes

- Dividing by the heat released instead of the heat taken in.
- Using a percentage such as 30 where a formula needs 0.30.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Heat engines](../heat_engines.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md), [Combustion Physics](../../../../fields/field_combustion_physics.md), [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Used to derive:** [Carnot limit on efficiency](../carnot_limit/carnot_limit.md)
- **Related:** [Heat engine energy balance](../heat_engine_balance/heat_engine_balance.md), [Body's mechanical efficiency](../../../biophysics/body_mechanics/body_efficiency/body_efficiency.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/4-2-heat-engines>: Efficiency as work divided by the heat taken in
<!-- END GENERATED: links -->
