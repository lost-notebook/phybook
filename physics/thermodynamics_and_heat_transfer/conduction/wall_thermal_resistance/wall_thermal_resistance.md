---
tags: [rule, derived]
---

# Thermal resistance of a flat wall

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
R_t = L / (k * A)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R_t` | thermal resistance | `K/W` |
| `L` | thickness of the wall | `m` |
| `k` | thermal conductivity | `W/(m*K)` |
| `A` | area of the wall | `m^2` |

- **Conditions:** `L > 0`; `k > 0`; `A > 0`
- **Assumes:** steady heat flow straight through a flat wall; constant thermal conductivity
- **Doesn't apply to:** curved walls, such as thick pipes
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A thick wall that conducts heat poorly has a high resistance. A larger area has a lower resistance, because it gives heat more ways through.

## Worked example

A 10 m² wall is 0.20 m thick, with `k = 0.50 W/(m·K)` (made-up values). Its resistance is `0.20 / (0.50 × 10) = 0.040 K/W`.

## When it works

Use it for one flat layer with steady heat flow. The air next to a wall adds resistance too.

## Common mistakes

- Leaving out the area when you need a value in K/W.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Conduction](../conduction.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Builds on:** [Fourier's law for a flat wall](../fourier_conduction/fourier_conduction.md), [Thermal resistance](../thermal_resistance/thermal_resistance.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node118.html>: Thermal resistance of a slab
<!-- END GENERATED: links -->
