---
tags: [result, derived]
---

# Motor with propeller: climb acceleration

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
a = (T - W - F_d) / m
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a` | acceleration, with up as positive | `m/s^2` |
| `T` | thrust | `N` |
| `W` | weight of everything being lifted | `N` |
| `F_d` | size of the air drag | `N` |
| `m` | mass of everything being lifted | `kg` |

- **Conditions:** `m > 0`; `F_d >= 0`; `W > 0`
- **Assumes:** moving up through still air; frictionless guide; weight, thrust and air drag are the only vertical forces; airflow on the body is very small or already included in the thrust
- **Doesn't apply to:** hovering near the ground; moving down
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the unit's acceleration while it's climbing. Thrust acts up, while weight and air drag act down. Positive means it's speeding up in the upward direction. A negative result means its climb is slowing down.

## Worked example

The unit has a mass of 1.2 kg and weighs 11.8 N. As it climbs, it has 15.0 N of thrust and 0.3 N of air drag (made-up values). Its acceleration is `(15.0 − 11.8 − 0.3) / 1.2 ≈ 2.4 m/s²`, upward.

## When it works

Use it only while the unit is moving **up**. If the unit changes direction, the air drag does too, so use the other formula. Thrust and drag often change with speed, so this gives the acceleration at one moment.

## Common mistakes

- Mixing up acceleration and speed. A unit can climb while its acceleration is downward.
- Using hover thrust data while the unit is moving quickly.
- Counting the airflow on the body twice.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Motor with propeller](../../motor_with_propeller.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Builds on:** [Newton's second law](../../../../physics/classical_mechanics/dynamics/newton_second_law/newton_second_law.md)
- **Related:** [Air drag](../../../../physics/fluid_dynamics/drag/air_drag/air_drag.md), [Weight](../../../../physics/classical_mechanics/forces/weight/weight.md)
- **Situations:** [Motor with propeller: Climbing](../../situations/motor_with_propeller_climbing.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-3-newtons-second-law>: Finding acceleration from the net outside force
- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/drag-equation/>: Air drag
<!-- END GENERATED: links -->
