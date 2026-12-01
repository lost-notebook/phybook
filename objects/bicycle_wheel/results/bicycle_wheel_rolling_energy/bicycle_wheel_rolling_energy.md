---
tags: [result, derived]
---

# Bicycle wheel: total rolling energy

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
K_total = (m + I / R**2) * v**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `K_total` | total kinetic energy | `J` |
| `m` | mass of the wheel | `kg` |
| `I` | moment of inertia about its axle | `kg*m^2` |
| `R` | wheel radius | `m` |
| `v` | speed of the wheel's centre | `m/s` |

- **Conditions:** `m > 0`; `I > 0`; `R > 0`
- **Assumes:** rigid, round wheel; rolling without slipping; its centre of mass is on the axle
- **Doesn't apply to:** a slipping or skidding wheel
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A rolling wheel has more kinetic energy than one sliding at the same speed, because it's also spinning. The spin has the same effect on its energy as adding mass `I/R²`.

## Worked example

A 1.5 kg wheel has a radius of 0.35 m and `I = 0.15 kg·m²`, and it rolls at 7.0 m/s (made-up values). Its energy is `(1.5 + 0.15 / 0.35²) × 7.0² / 2 ≈ 67 J`.

## When it works

Use it for a balanced wheel that isn't slipping. If it slips, its spin and forward speed aren't linked this way, so find each kinetic energy separately.

## Common mistakes

- Leaving out the spin energy.
- Using the moment of inertia about the point touching the ground. This formula needs the value about the axle.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Bicycle wheel](../../bicycle_wheel.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Builds on:** [Kinetic energy](../../../../physics/classical_mechanics/energy/kinetic_energy/kinetic_energy.md), [Rotational kinetic energy](../../../../physics/classical_mechanics/rotational_motion/rotational_kinetic_energy/rotational_kinetic_energy.md), [Rolling without slipping](../../../../physics/classical_mechanics/rotational_motion/rolling_without_slipping/rolling_without_slipping.md)
- **Situations:** [Bicycle wheel: Rolling at a steady speed](../../situations/bicycle_wheel_rolling.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/11-1-rolling-motion>: A rolling object has kinetic energy from moving forward and from spinning
<!-- END GENERATED: links -->
