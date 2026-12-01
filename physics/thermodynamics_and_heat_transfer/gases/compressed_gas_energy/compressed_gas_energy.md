---
tags: [rule, derived]
---

# Extra internal energy in compressed gas

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E_x = (p_1 - p_0) * V / (gamma - 1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_x` | extra internal energy compared with gas at pressure p_0 | `J` |
| `p_1` | starting absolute pressure | `Pa` |
| `p_0` | surrounding absolute pressure | `Pa` |
| `V` | container volume | `m^3` |
| `gamma` | ratio of specific heats | none |

- **Conditions:** `p_1 >= p_0`; `p_0 > 0`; `V > 0`; `gamma > 1`
- **Assumes:** ideal gas with constant specific heats; both states have the same volume
- **Doesn't apply to:** actual blast energy; checking whether a pressure vessel is safe
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This compares the internal energy of compressed gas with gas filling the **same volume** at the surrounding pressure. It's sometimes used as a rough measure of burst energy, but it **isn't the actual blast energy**. Lean uses `U = n C_v T` and `C_v = R/(γ − 1)`.

## Worked example

A 0.010 m³ container is at 200 000 Pa, and the surrounding pressure is 100 000 Pa, with `γ = 1.4`. The difference is `(200000 − 100000) × 0.010 / 0.4 = 2500 J` (made-up values).

## When it works

Actual burst effects depend on how the gas expands, the energy in the container, flying pieces and how it breaks. **This can't tell you whether a container is safe.**

## Common mistakes

- Using gauge pressure as the absolute pressure.
- Treating all this energy as blast energy.
- Using it to decide whether a pressure vessel is safe.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gases](../gases.md)
- **Fields:** [Explosion Physics](../../../../fields/field_explosion_physics.md), [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Ideal gas law](../ideal_gas_law/ideal_gas_law.md)
- **Used in results:** [Balloon: extra internal energy of the air](../../../../objects/bursting_balloon/results/bursting_balloon_gas_energy/bursting_balloon_gas_energy.md)
- **Related:** [Ideal gas with no heat transfer](../adiabatic_process/adiabatic_process.md)
- **Situations:** [Bursting balloon: Bursting](../../../../objects/bursting_balloon/situations/bursting_balloon_bursting.md)
- **Objects:** [Bursting balloon](../../../../objects/bursting_balloon/bursting_balloon.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/3-5-heat-capacities-of-an-ideal-gas>: Specific heats and internal energy of ideal gases
<!-- END GENERATED: links -->
