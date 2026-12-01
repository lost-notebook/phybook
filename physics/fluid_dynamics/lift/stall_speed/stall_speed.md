---
tags: [rule, derived]
---

# Stall speed in level flight

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_s = sqrt(2 * W / (rho * S * C_Lmax))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_s` | stall speed | `m/s` |
| `W` | size of the weight | `N` |
| `rho` | air density | `kg/m^3` |
| `S` | wing reference area | `m^2` |
| `C_Lmax` | largest measured lift coefficient | none |

- **Conditions:** `W > 0`; `rho > 0`; `S > 0`; `C_Lmax > 0`
- **Assumes:** steady, level flight; lift balances all the weight; C_Lmax was measured in matching conditions
- **Doesn't apply to:** turns or pulling up; setting safe flying speeds
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This is the slowest speed at which a wing can make enough lift for steady, level flight. Below it, even the largest lift coefficient can't support the weight.

## Worked example

A model plane weighs 2.0 N and has a wing area of 0.050 m². With `C_Lmax = 1.2` and an air density of 1.2 kg/m³, its stall speed is `√(2 × 2.0 / (1.2 × 0.050 × 1.2)) ≈ 7.5 m/s` (made-up values).

## When it works

Use it for steady, level flight. Turning or pulling up needs more lift, so the plane stalls at a higher speed. Flaps change `C_Lmax`. A wing can stall at **any speed** if its angle to the airflow is too large. Don't use this to set safe flying speeds.

## Common mistakes

- Treating it as a safe flying speed.
- Using the level-flight value in a turn.
- Thinking stalling means the engine has stopped.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lift](../lift.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Builds on:** [Lift](../lift_force/lift_force.md), [Newton's second law](../../../classical_mechanics/dynamics/newton_second_law/newton_second_law.md)

## Sources

- <https://www.nasa.gov/wp-content/uploads/2014/10/563411main_ftnl_student_manual.pdf>: Page 77: the lowest flying speed, from air density, the largest lift coefficient and wing loading
<!-- END GENERATED: links -->
