---
tags: [result, derived]
---

# Swing: speed at the lowest point

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v = sqrt(2 * g * L * (1 - cos(theta_0)))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | speed at the lowest point | `m/s` |
| `g` | strength of gravity | `m/s^2` |
| `L` | distance from the pivot to the centre of mass | `m` |
| `theta_0` | largest angle from vertical | `rad` |

- **Conditions:** `g > 0`; `L > 0`; `theta_0 >= 0`; `theta_0 <= pi/2`
- **Assumes:** no friction, air drag or pushing; rider isn't moving their body; chains stay tight; still at the highest point
- **Doesn't apply to:** a rider moving their body; someone pushing the swing
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the swing's fastest speed. It doesn't depend on mass, and **it isn't limited to small swings**.

## Worked example

With `L = 2.0 m` and a largest angle of 40°, where `g = 9.81 m/s²`, the speed is `√(2 × 9.81 × 2.0 × (1 − cos(40°))) ≈ 3.0 m/s` (made-up values).

## When it works

Use it while the chains stay tight, with angles up to 90°. Friction and air drag make the real speed lower. If the rider moves their body, they can add energy.

## Common mistakes

- Measuring the angle from horizontal.
- Measuring only to the seat instead of the rider's centre of mass.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Playground swing](../../playground_swing.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md), [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Kinetic energy](../../../../physics/classical_mechanics/energy/kinetic_energy/kinetic_energy.md), [Gravitational energy near the Earth's surface](../../../../physics/classical_mechanics/energy/gravitational_potential_energy/gravitational_potential_energy.md), [Conservation of mechanical energy](../../../../physics/classical_mechanics/energy/mechanical_energy_conservation/mechanical_energy_conservation.md)
- **Situations:** [Playground swing: Swinging freely](../../situations/playground_swing_swinging.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/8-3-conservation-of-energy>: Kinetic and potential energy of a pendulum
<!-- END GENERATED: links -->
