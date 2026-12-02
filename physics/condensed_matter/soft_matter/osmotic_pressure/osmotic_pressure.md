---
tags: [rule, law]
---

# Osmotic pressure of a dilute solution

<!-- BEGIN GENERATED: facts -->
**Law**

```text
P_os = c * R * T
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P_os` | osmotic pressure | `Pa` |
| `c` | concentration of dissolved particles | `mol/m^3` |
| `R` | molar gas constant | `J/(mol*K)` |
| `T` | absolute temperature | `K` |

- **Conditions:** `c >= 0`; `R > 0`; `T > 0`
- **Assumes:** dilute solution that behaves ideally; the membrane lets the solvent through but not the dissolved particles; c counts every separate dissolved particle
- **Doesn't apply to:** concentrated solutions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When a membrane lets water through but not what's dissolved in it, water flows towards the stronger solution. The **osmotic pressure** is the pressure needed to stop that flow. It looks just like the ideal gas law, and it matters a lot for living cells.

## Worked example

A made-up solution has `c = 300 mol/m³` at 310 K. Its osmotic pressure is `P_os = 300 × 8.314 × 310 = 7.7 × 10⁵ Pa`.

## When it works

Use it for dilute solutions. If a salt splits into ions, count each ion. Strong solutions don't follow it well. Note the unit: 1 mol/L is 1000 mol/m³.

## Common mistakes

- Using mol/L without converting to mol/m³.
- Forgetting that salts split into several particles.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Soft matter](../soft_matter.md)
- **Also in:** [Thermodynamics and heat transfer](../../../thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md), [Biophysics](../../../biophysics/biophysics.md)
- **Fields:** [Soft Matter Physics](../../../../fields/field_soft_matter_physics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md), [Biomechanics](../../../../fields/field_biomechanics.md)
- **Related:** [Ideal gas law](../../../thermodynamics_and_heat_transfer/gases/ideal_gas_law/ideal_gas_law.md)

## Sources

- <https://openstax.org/books/chemistry-2e/pages/11-4-colligative-properties>: Osmotic pressure of a solution, Π = MRT
<!-- END GENERATED: links -->
