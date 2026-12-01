---
tags: [rule, derived]
---

# Work by a gas at constant pressure

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
W = p * dV
```

| Symbol | Meaning | Unit |
|---|---|---|
| `W` | work done by the gas | `J` |
| `p` | constant pressure on the piston | `Pa` |
| `dV` | increase in volume | `m^3` |

- **Conditions:** `p > 0`
- **Assumes:** constant pressure on the piston; gas pushes one straight-moving piston; expansion, for this proof
- **Doesn't apply to:** changing pressure
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As a gas expands, it pushes on its surroundings and does work. Lean proves this from the force on a piston and the distance it moves. **The proof covers expansion.** If the gas is squeezed, `dV` is negative, and so is the work it does.

## Worked example

A gas expands by 0.0020 m³ at 100 000 Pa (made-up values). It does `100 000 × 0.0020 = 200 J` of work.

## When it works

Use it when the pressure stays constant. If pressure changes, use an integral, such as in the constant-temperature rule.

## Common mistakes

- Using it when the pressure changes a lot.
- Mixing up work done by the gas and work done on it.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gases](../gases.md)
- **Fields:** [Thermodynamics](../../../../fields/field_thermodynamics.md)
- **Builds on:** [Pressure](../../../fluid_dynamics/pressure/fluid_pressure/fluid_pressure.md), [Work](../../../classical_mechanics/energy/work/work.md)
- **Related:** [Work by a gas at constant temperature](../isothermal_work/isothermal_work.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/3-2-work-heat-and-internal-energy>: Work done by a gas as its volume changes
<!-- END GENERATED: links -->
