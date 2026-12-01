---
tags: [rule, experimental]
---

# Critical field of a type-I superconductor

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
B_c = B_c0 * (1 - (T / T_c)**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `B_c` | critical field at temperature T | `T` |
| `B_c0` | measured critical field at absolute zero | `T` |
| `T` | absolute temperature | `K` |
| `T_c` | critical temperature without a magnetic field | `K` |

- **Conditions:** `B_c0 > 0`; `T >= 0`; `T_c > 0`; `T <= T_c`
- **Assumes:** type-I superconductor; long, thin sample along the field; temperature is no more than T_c
- **Doesn't apply to:** type-II superconductors; temperatures above T_c
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A strong enough magnetic field stops a type-I superconductor from superconducting. This formula closely matches many measurements. The limit falls to zero at the **critical temperature**.

## Worked example

At half the critical temperature, the limit is `1 − (1 / 2)² = 0.75` times its value at absolute zero.

## When it works

Other sample shapes can let normal areas form at a lower field. **Type-II superconductors have two critical fields**, so they need another rule.

## Common mistakes

- Using it for a type-II superconductor.
- Using Celsius instead of kelvin.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Superconductivity](../superconductivity.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-8-superconductivity>: Critical magnetic field and temperature
<!-- END GENERATED: links -->
