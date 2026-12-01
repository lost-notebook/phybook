---
tags: [result, derived]
---

# Drone: thrust from each propeller

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T_r = W / 4
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T_r` | thrust from each propeller | `N` |
| `W` | total weight | `N` |

- **Conditions:** `W > 0`
- **Assumes:** steady, level hover; four equal thrusts; weight and propeller thrust are the only vertical forces; airflow force on the body can be ignored
- **Doesn't apply to:** a tilted or unbalanced drone; choosing motors without spare thrust
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In an ideal hover, each propeller supports **one quarter** of the total weight.

## Worked example

A 12 N drone needs `12 / 4 = 3.0 N` from each propeller (made-up values).

## When it works

Use it only when the centre of mass is in the middle and the drone isn't tilted. Each propeller needs extra thrust available to control the drone, and one motor failing can make it crash.

## Common mistakes

- Using the total thrust for each propeller.
- Choosing motors that can only just make this thrust. The drone would have no spare thrust for control.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Drone with four propellers](../../drone.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md), [Dynamics](../../../../fields/field_dynamics.md)
- **Builds on:** [Balanced forces](../../../../physics/classical_mechanics/statics/force_equilibrium/force_equilibrium.md)
- **Used in results:** [Drone: ideal hover power](../drone_hover_power/drone_hover_power.md)
- **Related:** [Weight](../../../../physics/classical_mechanics/forces/weight/weight.md), [Propeller thrust](../../../../physics/fluid_dynamics/propellers/propeller_thrust/propeller_thrust.md)
- **Situations:** [Drone with four propellers: Hovering away from the ground](../../situations/drone_hovering.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-3-newtons-second-law>: Balancing forces
<!-- END GENERATED: links -->
