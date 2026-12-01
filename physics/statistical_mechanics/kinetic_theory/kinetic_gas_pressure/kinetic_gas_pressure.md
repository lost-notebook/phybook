---
tags: [rule, derived]
---

# Gas pressure from moving molecules

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
p * V = N * m * v2 / 3
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p` | pressure | `Pa` |
| `V` | volume | `m^3` |
| `N` | number of molecules | none |
| `m` | mass of one molecule | `kg` |
| `v2` | average of the molecular speeds squared | `m^2/s^2` |

- **Conditions:** `V > 0`; `N > 0`; `m > 0`
- **Assumes:** many molecules that act like points; elastic wall collisions; motion is the same in every direction on average; no forces between molecules except during brief collisions
- **Doesn't apply to:** dense gases where forces between molecules matter
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Molecules push on the walls when they bounce off. Lean uses a cube of side `L`. For each molecule, the average force on one wall is `mvₓ²/L`. Motion has the same average in three directions, so the average of `vₓ²` is **one third** of the average speed squared.

## Worked example

With `N = 6.0 × 10²³`, `m = 4.65 × 10⁻²⁶ kg` and `v2 = 2.67 × 10⁵ m²/s²` in 0.025 m³, the pressure is `6.0 × 10²³ × 4.65 × 10⁻²⁶ × 2.67 × 10⁵ / (3 × 0.025) ≈ 99 300 Pa` (made-up values).

## When it works

It works for an ideal gas in equilibrium and any container shape. The proof uses a cube. Dense gases need to include forces between molecules.

## Common mistakes

- Squaring the average speed. Use the average of the **squared speeds**.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Kinetic theory](../kinetic_theory.md)
- **Fields:** [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Pressure](../../../fluid_dynamics/pressure/fluid_pressure/fluid_pressure.md)
- **Used to derive:** [Molecular kinetic energy and temperature](../molecular_energy/molecular_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/2-2-pressure-temperature-and-rms-speed>: Gas pressure from molecular motion
<!-- END GENERATED: links -->
