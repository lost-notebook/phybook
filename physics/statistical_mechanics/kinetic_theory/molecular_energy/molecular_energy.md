---
tags: [rule, derived]
---

# Molecular kinetic energy and temperature

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
K_av = 3 * k_B * T / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `K_av` | average translational kinetic energy of one molecule | `J` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |

- **Conditions:** `k_B > 0`; `T > 0`
- **Assumes:** ideal gas in equilibrium; only movement from place to place is counted
- **Doesn't apply to:** gases where quantum effects or forces between molecules matter
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Temperature measures the **average kinetic energy** of gas molecules moving from place to place. It doesn't depend on their mass. Lean combines the two gas pressure rules, with `nR = Nk_B`.

## Worked example

At 300 K, the average energy is `3 × 1.381 × 10⁻²³ × 300 / 2 ≈ 6.2 × 10⁻²¹ J` for each molecule.

## When it works

It doesn't include rotation, vibration or forces between molecules. Quantum effects can matter at very low temperatures.

## Common mistakes

- Including rotational energy in this 3/2.
- Using Celsius instead of kelvin.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Kinetic theory](../kinetic_theory.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Ideal gas law](../../../thermodynamics_and_heat_transfer/gases/ideal_gas_law/ideal_gas_law.md), [Gas pressure from moving molecules](../kinetic_gas_pressure/kinetic_gas_pressure.md)
- **Used to derive:** [Root-mean-square speed of gas molecules](../rms_molecular_speed/rms_molecular_speed.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/2-2-pressure-temperature-and-rms-speed>: Average molecular kinetic energy and temperature
<!-- END GENERATED: links -->
