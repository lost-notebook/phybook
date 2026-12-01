---
tags: [rule, experimental]
---

# Reaction speed and temperature (Arrhenius)

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
k_r = A_r * exp(-E_a / (R * T))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `k_r` | rate constant; its units depend on the reaction | `varies` |
| `A_r` | measured constant, in the same units as k_r | `varies` |
| `E_a` | measured activation energy | `J/mol` |
| `R` | gas constant | `J/(mol*K)` |
| `T` | absolute temperature | `K` |

- **Conditions:** `A_r > 0`; `E_a >= 0`; `R > 0`; `T > 0`
- **Assumes:** the same reaction steps control the speed; A_r and E_a are constant over this temperature range
- **Doesn't apply to:** predicting flame speed or safety by itself
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Molecules need enough energy to react. Many reactions speed up a lot as they get hotter, which helps explain why fuel usually needs a spark or flame to start burning.

## Worked example

With `E_a = 100 000 J/mol`, going from 300 K to 310 K makes the rate constant about `e^(100000 / 8.314 × (1 / 300 − 1 / 310)) ≈ 3.6` times larger (made-up activation energy).

## When it works

Combustion involves many reactions, and their constants only work in the tested temperature range. This gives one reaction's rate constant, **not a flame's speed**.

## Common mistakes

- Using Celsius instead of kelvin.
- Using one reaction to predict an entire flame.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Combustion](../combustion.md)
- **Fields:** [Combustion Physics](../../../../fields/field_combustion_physics.md)
- **Related:** [Diffusion and temperature](../../../materials_and_solid_mechanics/diffusion/diffusion_temperature/diffusion_temperature.md)
- **Situations:** [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md)
- **Objects:** [Gas stove](../../../../objects/gas_stove/gas_stove.md)

## Sources

- <https://ocw.mit.edu/courses/3-091sc-introduction-to-solid-state-chemistry-fall-2010/e984fbef910102c34ac5ef86f1c939c8_MIT3_091SCF09_aln09.pdf>: Arrhenius behaviour of rates that depend on temperature
<!-- END GENERATED: links -->
