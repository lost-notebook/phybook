---
tags: [rule, experimental]
---

# Rotor ground effect (Cheeseman–Bennett)

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
T_g = T / (1 - (R / (4 * z))**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T_g` | thrust near the ground | `N` |
| `T` | thrust away from the ground at the same power | `N` |
| `R` | rotor radius | `m` |
| `z` | rotor height above the ground | `m` |

- **Conditions:** `T > 0`; `R > 0`; `z >= 0.6 * R`
- **Assumes:** single rotor hovering over flat ground; same power near the ground and away from it
- **Doesn't apply to:** forward flight; several rotors close together, unless tested; rough or sloping ground
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Near the ground, the air below a rotor can't move away as freely. This slows the air through the rotor, so the same power can produce more thrust.

NASA lists several models based on tests. This rule uses the basic Cheeseman–Bennett one. NASA gives it as a power factor, `f_g`. The thrust ratio at constant power is `f_g^(−2/3)`, which gives this formula.

## Worked example

A rotor with a 0.15 m radius hovers 0.15 m above the ground. Away from the ground, the same power gives 10 N of thrust (made-up values). Near the ground, the thrust is `10 / (1 − (0.15 / (4 × 0.15))²) ≈ 10.7 N`.

## When it works

Use it for a single rotor hovering over flat ground. NASA says these models break down below `z = 0.3R`, and its test data only goes down to about `z = 0.6R`. This rule uses `0.6R` as its lower limit. The effect is usually very small above `z = 3R`.

The data comes mainly from helicopters. Test small propellers and drones with several rotors, as they can behave differently.

## Common mistakes

- Using the rotor's diameter as `R`, or the height of the body as `z`.
- Comparing thrust at the same spin speed. This formula compares it at the **same power**.
- Using it when the measured thrust already includes ground effect.
- Using it very close to the ground, where it gives unrealistic results.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Propellers](../propellers.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md), [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Related:** [Propeller thrust](../propeller_thrust/propeller_thrust.md), [Ideal hover thrust](../../rotor_momentum_theory/hover_thrust/hover_thrust.md)
- **Situations:** [Motor with propeller: Hovering near the ground](../../../../objects/motor_with_propeller/situations/motor_with_propeller_hovering_near_ground.md)
- **Objects:** [Motor with propeller](../../../../objects/motor_with_propeller/motor_with_propeller.md)

## Sources

- <https://rotorcraft.arc.nasa.gov/ndarc/media/Files/reportsAndPapers/NDARC-NASA-TP-2009-215402.pdf>: Pages 87–88: the Cheeseman–Bennett model, thrust at constant power, and height limits
<!-- END GENERATED: links -->
