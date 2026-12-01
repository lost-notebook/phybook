---
tags: [rule, derived]
---

# Air needed to burn a hydrocarbon

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
AF_st = (1 + r) * (x + y / 4) * M_a / M_f
```

| Symbol | Meaning | Unit |
|---|---|---|
| `AF_st` | air–fuel ratio by mass for exactly enough air | none |
| `r` | moles of other gases in air for each mole of oxygen, about 3.76 | none |
| `x` | carbon atoms in each fuel molecule | none |
| `y` | hydrogen atoms in each fuel molecule | none |
| `M_a` | average mass of one mole of air | `kg/mol` |
| `M_f` | mass of one mole of fuel | `kg/mol` |

- **Conditions:** `r > 0`; `x >= 0`; `y >= 0`; `M_a > 0`; `M_f > 0`
- **Assumes:** fuel contains only carbon and hydrogen; all carbon becomes carbon dioxide and all hydrogen becomes water; other gases in the air don't react
- **Doesn't apply to:** fuels that contain oxygen; incomplete burning; adjusting real gas equipment
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Each carbon atom needs two oxygen atoms, and every two hydrogen atoms need one. Lean balances the **oxygen atoms**, then converts moles of air and fuel to mass.

## Worked example

Methane, CH₄, has `x = 1`, `y = 4` and `M_f = 0.01604 kg/mol`. With `M_a = 0.02897 kg/mol`, `AF_st = 4.76 × (1 + 4 / 4) × 0.02897 / 0.01604 ≈ 17.2`.

## When it works

Use it for fuels containing only carbon and hydrogen. If the fuel already contains oxygen, it needs less air. **Never adjust real gas equipment using this formula.**

## Common mistakes

- Forgetting that most of air isn't oxygen.
- Using it without changes for a fuel that contains oxygen, such as ethanol.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Combustion](../combustion.md)
- **Fields:** [Combustion Physics](../../../../fields/field_combustion_physics.md)
- **Builds on:** [Air–fuel ratio](../air_fuel_ratio/air_fuel_ratio.md)
- **Related:** [Equivalence ratio](../equivalence_ratio/equivalence_ratio.md)
- **Situations:** [Gas stove: Heating water](../../../../objects/gas_stove/situations/gas_stove_heating_water.md)
- **Objects:** [Gas stove](../../../../objects/gas_stove/gas_stove.md)

## Sources

- <https://ocw.mit.edu/courses/2-60j-fundamentals-of-advanced-energy-conversion-spring-2020/14a05eef6de3152e00ec832f9d72e903_MIT2_60s20_lec5.pdf>: Balancing atoms and finding the ratio for exactly enough air
<!-- END GENERATED: links -->
