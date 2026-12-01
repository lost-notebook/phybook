---
tags: [rule, definition]
---

# Thrust-specific fuel consumption

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
TSFC = m_f / F
```

| Symbol | Meaning | Unit |
|---|---|---|
| `TSFC` | fuel used for each newton of thrust, every second | `kg/(N*s)` |
| `m_f` | mass flow rate of fuel | `kg/s` |
| `F` | thrust | `N` |

- **Conditions:** `m_f > 0`; `F > 0`
- **Assumes:** steady engine operation
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This shows how much fuel an engine uses each second for every newton of thrust. A **lower** value is better.

## Worked example

A jet uses 0.50 kg/s of fuel to make 30 000 N (made-up values). Its value is `0.50 / 30000 ≈ 1.7 × 10⁻⁵ kg/(N·s)`.

## When it works

Compare engines at the same speed, height and power. Propeller engines often use fuel per unit of **power** instead.

## Common mistakes

- Including the air. Count only fuel.
- Comparing thrust-based and power-based values.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Jet and rocket propulsion](../jet_and_rocket_propulsion.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Related:** [Specific impulse](../specific_impulse/specific_impulse.md)

## Sources

- <https://www.grc.nasa.gov/www/k-12/airplane/sfc.html>: Specific fuel consumption
<!-- END GENERATED: links -->
