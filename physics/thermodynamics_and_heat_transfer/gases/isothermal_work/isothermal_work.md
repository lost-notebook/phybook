---
tags: [rule, derived]
---

# Work by a gas at constant temperature

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
W = n * R * T * log(V_2 / V_1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `W` | work done by the gas | `J` |
| `n` | amount of gas | `mol` |
| `R` | gas constant | `J/(mol*K)` |
| `T` | constant absolute temperature | `K` |
| `V_2` | final volume | `m^3` |
| `V_1` | starting volume | `m^3` |

- **Conditions:** `n > 0`; `R > 0`; `T > 0`; `V_1 > 0`; `V_2 > 0`
- **Assumes:** ideal gas; constant temperature; change slow enough for the gas to stay close to equilibrium; no friction
- **Doesn't apply to:** fast changes; changing temperature
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When a gas expands slowly at constant temperature, its pressure falls. Lean finds the work by adding up pressure times each small change in volume, using an integral. In this formula, `log` means the **natural logarithm** (ln).

## Worked example

1.0 mol of gas at 300 K doubles in volume (made-up values). It does `1.0 × 8.314 × 300 × ln 2 ≈ 1730 J` of work.

## When it works

Use it when an ideal gas can exchange enough heat to stay at the same temperature. A fast expansion usually cools the gas, so this doesn't apply.

## Common mistakes

- Using base-10 logarithms.
- Assuming no heat flows because the temperature is constant. An ideal gas must take in as much heat as the work it does.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gases](../gases.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Ideal gas law](../ideal_gas_law/ideal_gas_law.md)
- **Related:** [Work by a gas at constant pressure](../constant_pressure_work/constant_pressure_work.md), [First law of thermodynamics](../../laws_of_thermodynamics/first_law_thermodynamics/first_law_thermodynamics.md), [Ideal gas with no heat transfer](../adiabatic_process/adiabatic_process.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/3-4-thermodynamic-processes>: Changes at constant temperature
- <https://openstax.org/books/university-physics-volume-2/pages/3-2-work-heat-and-internal-energy>: Work as an integral of pressure over volume
<!-- END GENERATED: links -->
