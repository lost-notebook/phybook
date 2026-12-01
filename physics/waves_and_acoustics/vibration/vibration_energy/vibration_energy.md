---
tags: [rule, derived]
---

# Energy of a mass vibrating on a spring

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E = k * A**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E` | total vibration energy | `J` |
| `k` | spring constant | `N/m` |
| `A` | largest distance from the balance point | `m` |

- **Conditions:** `k > 0`; `A >= 0`
- **Assumes:** ideal spring; no damping; energy is zero at rest at the balance point
- **Doesn't apply to:** significant damping
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As a mass vibrates, energy moves between kinetic energy and the spring. At its farthest point, the mass stops for a moment, so **all the energy is in the spring**.

## Worked example

With `k = 200 N/m` and `A = 0.050 m`, the energy is `200 × 0.050² / 2 = 0.25 J` (made-up values).

## When it works

Use it when the spring follows Hooke's law and damping is small. Doubling `A` gives four times the energy.

## Common mistakes

- Using the full distance from one side to the other as `A`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Vibration](../vibration.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md), [Wave Physics](../../../../fields/field_wave_physics.md)
- **Builds on:** [Kinetic energy](../../../classical_mechanics/energy/kinetic_energy/kinetic_energy.md), [Energy stored in a spring](../../../classical_mechanics/energy/spring_potential_energy/spring_potential_energy.md)
- **Related:** [Simple harmonic motion](../../../classical_mechanics/oscillations/simple_harmonic_motion/simple_harmonic_motion.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-2-energy-in-simple-harmonic-motion>: Energy in simple harmonic motion
<!-- END GENERATED: links -->
