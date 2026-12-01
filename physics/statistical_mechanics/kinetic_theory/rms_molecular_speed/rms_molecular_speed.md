---
tags: [rule, derived]
---

# Root-mean-square speed of gas molecules

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_rms = sqrt(3 * k_B * T / m)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_rms` | square root of the average squared speed | `m/s` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |
| `m` | mass of one molecule | `kg` |

- **Conditions:** `k_B > 0`; `T > 0`; `m > 0`
- **Assumes:** ideal gas in equilibrium; molecules move much slower than light
- **Doesn't apply to:** speeds close to the speed of light
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Lighter molecules move faster at the same temperature. The RMS speed comes from their average kinetic energy, but molecules in the gas have **many different speeds**.

## Worked example

Nitrogen molecules have a mass of about `4.65 × 10⁻²⁶ kg`. At 300 K, `v_rms = √(3 × 1.381 × 10⁻²³ × 300 / (4.65 × 10⁻²⁶)) ≈ 517 m/s`.

## When it works

It isn't the simple average speed or the most common speed. Use the mass of one **molecule**.

## Common mistakes

- Using the mass of one mole with `k_B`.
- Assuming every molecule has this speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Kinetic theory](../kinetic_theory.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Molecular kinetic energy and temperature](../molecular_energy/molecular_energy.md), [Kinetic energy](../../../classical_mechanics/energy/kinetic_energy/kinetic_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/2-2-pressure-temperature-and-rms-speed>: Root-mean-square molecular speed
<!-- END GENERATED: links -->
