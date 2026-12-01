---
tags: [result, derived]
---

# Motor with propeller: full-power thrust

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
a = C_Q * rho * D**5
b = 2 * pi * K_t**2 / (R + r)
c = K_t * emf / (R + r) - tau_f
n = (sqrt(b**2 + 4 * a * c) - b) / (2 * a)
T = C_T * rho * n**2 * D**4
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a` | air's resisting torque divided by n squared | `N*m*s^2` |
| `b` | how much motor torque falls as n rises | `N*m*s` |
| `c` | shaft torque that would be left at zero speed | `N*m` |
| `n` | steady spin speed, in turns per second | `rev/s` |
| `T` | thrust | `N` |
| `C_T` | measured thrust coefficient | none |
| `C_Q` | measured torque coefficient | none |
| `rho` | air density | `kg/m^3` |
| `D` | propeller diameter | `m` |
| `K_t` | torque constant | `N*m/A` |
| `R` | winding resistance, including wires | `ohm` |
| `r` | battery internal resistance | `ohm` |
| `emf` | battery voltage with no current flowing | `V` |
| `tau_f` | motor friction torque | `N*m` |

- **Conditions:** `C_T > 0`; `C_Q > 0`; `rho > 0`; `D > 0`; `K_t > 0`; `R > 0`; `r >= 0`; `emf > 0`; `tau_f >= 0`; `c >= 0`
- **Assumes:** simple DC motor connected directly to the battery at full power; steady spin and current; all the values stay constant and match these conditions; motor, battery and wires stay within their limits; motor and battery carry the same current; C_T and C_Q apply at this height and airspeed
- **Doesn't apply to:** a speed controller, unless it connects the battery straight to the motor; currents or temperatures above any part's limit; safe load limits
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives thrust **from the battery, motor and propeller**. At full power, the propeller speeds up until the motor's shaft torque matches the air's resisting torque. Lean combines seven rules and solves the balance for the spin speed.

If these are the actual conditions in which the unit must hover, use this thrust as `T_max` in the maximum extra mass result.

## Worked example

With `C_T = 0.10`, `C_Q = 0.0080`, `ρ = 1.2 kg/m³` and `D = 0.30 m`, `a ≈ 2.33 × 10⁻⁵`. With `K_t = 0.020 N·m/A`, `R = 0.10 Ω`, `r = 0.020 Ω`, `emf = 12.6 V` and `τ_f = 0.010 N·m`, `b ≈ 0.0209` and `c = 2.09`. So `n ≈ 91` turns per second and `T ≈ 8.0` N. The current is about 10 A (made-up values).

## When it works

**Check the current and temperature limits.** This result can't tell you whether the parts are safe. It also doesn't include a speed controller. Use `C_T` and `C_Q` for the actual height and airspeed. Battery voltage, motor resistance and motor friction can all change during use, so test the real unit too. Use it only when `c ≥ 0`. If `c` is negative, the motor can't keep the propeller turning.

## Common mistakes

- Using RPM for `n`.
- Using a motor's KV as `K_t`.
- Ignoring the speed controller or the battery's current limit.
- Treating this thrust as a safe load limit.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Motor with propeller](../../motor_with_propeller.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Battery voltage under load](../../../../physics/electromagnetism/batteries/battery_terminal_voltage/battery_terminal_voltage.md), [DC motor voltage at steady current](../../../../physics/electromagnetism/electric_motors/motor_voltage_balance/motor_voltage_balance.md), [Motor back-EMF](../../../../physics/electromagnetism/electric_motors/motor_back_emf/motor_back_emf.md), [Angular speed from turns per second](../../../../physics/classical_mechanics/rotational_motion/spin_rate/spin_rate.md), [DC motor torque](../../../../physics/electromagnetism/electric_motors/dc_motor_torque/dc_motor_torque.md), [Motor shaft torque](../../../../physics/electromagnetism/electric_motors/motor_shaft_torque/motor_shaft_torque.md), [Propeller torque](../../../../physics/fluid_dynamics/propellers/propeller_torque/propeller_torque.md), [Propeller thrust](../../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md)
- **Related:** [Motor with propeller: maximum extra mass](../motor_with_propeller_maximum_extra_mass/motor_with_propeller_maximum_extra_mass.md)
- **Situations:** [Motor with propeller: Hovering away from the ground](../../situations/motor_with_propeller_hovering.md)

## Sources

- <https://ocw.mit.edu/courses/2-12-introduction-to-robotics-fall-2005/9158f91fc935aae58345446fc110f6e7_chapter2.pdf>: The DC motor circuit, torque and back-EMF
- <https://ntrs.nasa.gov/api/citations/19900017265/downloads/19900017265.pdf>: A DC motor model with resistance, back-EMF and friction. It also applies to brushless motors if the constants are used carefully (equations 1–8, pages 87–88, PDF pages 95–96)
- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Section 11.7.4: propeller thrust and torque coefficients
- <https://openstax.org/books/university-physics-volume-2/pages/10-1-electromotive-force>: Battery voltage and internal resistance
<!-- END GENERATED: links -->
