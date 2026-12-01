---
tags: [rule, derived]
---

# Betz limit

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
C_P <= 16 / 27
```

| Symbol | Meaning | Unit |
|---|---|---|
| `C_P` | fraction of the wind's power taken by the turbine | none |

- **Conditions:** `C_P >= 0`
- **Assumes:** ideal open rotor in steady, uniform wind; air moves straight through the rotor without swirl; air slows evenly and has constant density; air never moves backward
- **Doesn't apply to:** ducted turbines without checking the area; electrical output
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An ideal open wind turbine can take at most `16/27`, or about **59.3%**, of the power in the wind through its rotor area. If it stopped the air completely, no more air could pass through. The best balance in this model is when air far behind moves at one third of the wind speed.

Let `x` be the speed behind the rotor divided by the wind speed. Momentum, power and the average speed at the rotor give `C_P = (1 + x)(1 − x²)/2`. Lean proves this is never more than `16/27` when `0 ≤ x ≤ 1`.

## Worked example

If wind through the rotor area carries 30 700 W, the ideal limit is `30700 × 16 / 27 ≈ 18 200 W` (made-up value).

## When it works

Real turbines take less because of blade drag and other losses. Rotors inside ducts or channels can need a different reference area or model.

## Common mistakes

- Treating the limit as electrical output.
- Comparing a ducted turbine without checking which area it uses.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Renewable energy](../renewable_energy.md)
- **Fields:** [Environmental Physics](../../../../fields/field_environmental_physics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Builds on:** [Power from a moving force](../../../classical_mechanics/energy/mechanical_power/mechanical_power.md), [Power carried by wind](../wind_power/wind_power.md)
- **Used in results:** [Wind turbine: ideal power limit](../../../../objects/wind_turbine/results/wind_turbine_power_limit/wind_turbine_power_limit.md)
- **Related:** [Propulsive efficiency](../../../fluid_dynamics/jet_and_rocket_propulsion/propulsive_efficiency/propulsive_efficiency.md)
- **Situations:** [Wind turbine: Running in steady wind](../../../../objects/wind_turbine/situations/wind_turbine_running.md)
- **Objects:** [Wind turbine](../../../../objects/wind_turbine/wind_turbine.md)

## Sources

- <https://ocw.mit.edu/courses/2-60j-fundamentals-of-advanced-energy-conversion-spring-2020/68aba3c8ecd226970e77565ae4ba3a03_MIT2_60s20_lec22.pdf>: The turbine model, and how it leads to the Betz limit (slide 15)
- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/propeller-thrust/>: Rotor thrust from momentum, and the speed at the disk
<!-- END GENERATED: links -->
