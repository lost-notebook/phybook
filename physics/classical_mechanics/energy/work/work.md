---
tags: [rule, definition]
---

# Work

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
W_F = F * d * cos(theta)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `W_F` | work done by the force | `J` |
| `F` | size of the force | `N` |
| `d` | size of the displacement | `m` |
| `theta` | angle between the force and the displacement | `rad` |

- **Conditions:** `F >= 0`; `d >= 0`
- **Assumes:** constant force; straight displacement
- **Doesn't apply to:** changing forces or curved paths, unless split into small steps
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Work measures how much energy a force transfers as something moves. Only the part of the force **along the motion** does work. Work can be negative, such as when friction slows something down.

## Worked example

You pull a box 3.0 m with a 10 N force in the direction it moves (made-up values). You do `10 × 3.0 × cos 0° = 30 J` of work.

## When it works

Use it for a constant force and a straight path. If the force changes, add up the work over many small steps.

## Common mistakes

- Saying a force does work when nothing moves.
- Forgetting the angle. A force at right angles to the motion does no work.
- Mixing up work (in joules) and weight, which can both be written as `W`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Energy](../energy.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Used to derive:** [Work–energy theorem](../work_energy_theorem/work_energy_theorem.md), [Voltage in a uniform electric field](../../../electromagnetism/electrostatics/uniform_field_voltage/uniform_field_voltage.md), [Work by a gas at constant pressure](../../../thermodynamics_and_heat_transfer/gases/constant_pressure_work/constant_pressure_work.md)
- **Related:** [Body's mechanical efficiency](../../../biophysics/body_mechanics/body_efficiency/body_efficiency.md), [Work and potential energy](../conservative_work/conservative_work.md), [Power from a moving force](../mechanical_power/mechanical_power.md), [Voltage](../../../electromagnetism/electrostatics/voltage/voltage.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/7-1-work>: Work done by a force, including a constant one
<!-- END GENERATED: links -->
