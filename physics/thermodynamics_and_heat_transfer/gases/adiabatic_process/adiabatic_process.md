---
tags: [rule, derived]
---

# Ideal gas with no heat transfer

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
p_1 * V_1**gamma = p_2 * V_2**gamma
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p_1` | starting absolute pressure | `Pa` |
| `V_1` | starting volume | `m^3` |
| `gamma` | ratio of specific heats | none |
| `p_2` | final absolute pressure | `Pa` |
| `V_2` | final volume | `m^3` |

- **Conditions:** `p_1 > 0`; `V_1 > 0`; `p_2 > 0`; `V_2 > 0`; `gamma > 1`
- **Assumes:** ideal gas with constant specific heats; no heat transfer; change slow enough for the gas to stay close to equilibrium; no friction
- **Doesn't apply to:** sudden free expansion; significant heat transfer
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When no heat is transferred, a gas cools as it expands and warms as it's squeezed. For air near room temperature, `γ` is about 1.4.

Lean proves this using calculus, the ideal gas law and an energy balance at each moment: without heat transfer, the rate of change of internal energy is minus the rate of work, `n C_v T′ = −p V′`.

## Worked example

A gas with `γ = 1.4` starts at 100 000 Pa and is squeezed to half its volume (made-up values). Its pressure becomes `100 000 × 2^1.4 ≈ 264 000 Pa`.

## When it works

Use it for a well-insulated gas, or a change quick enough for little heat to transfer. The change must also be **slow enough for the gas pressure to stay almost even**. A sudden release into empty space doesn't meet this condition.

## Common mistakes

- Assuming no heat transfer means constant temperature.
- Using gauge pressure.
- Using it for a sudden free expansion.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gases](../gases.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Ideal gas law](../ideal_gas_law/ideal_gas_law.md)
- **Related:** [First law of thermodynamics](../../laws_of_thermodynamics/first_law_thermodynamics/first_law_thermodynamics.md), [Work by a gas at constant temperature](../isothermal_work/isothermal_work.md), [Cooling of rising dry air](../../../earth_and_environmental_physics/atmosphere/dry_lapse_rate/dry_lapse_rate.md), [Potential temperature](../../../earth_and_environmental_physics/atmosphere/potential_temperature/potential_temperature.md), [Extra internal energy in compressed gas](../compressed_gas_energy/compressed_gas_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/3-6-adiabatic-processes-for-an-ideal-gas>: Adiabatic changes in an ideal gas, worked out from the first law
<!-- END GENERATED: links -->
