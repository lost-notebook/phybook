---
tags: [rule, derived]
---

# Twisting a round shaft

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
J = pi * R**4 / 2
phi = T * L / (G * J)
tau_max = T * R / J
```

| Symbol | Meaning | Unit |
|---|---|---|
| `J` | polar second moment of area | `m^4` |
| `R` | shaft radius | `m` |
| `phi` | angle of twist | `rad` |
| `T` | torque | `N*m` |
| `L` | shaft length | `m` |
| `G` | shear modulus | `Pa` |
| `tau_max` | highest shear stress, at the surface | `Pa` |

- **Conditions:** `R > 0`; `L > 0`; `G > 0`
- **Assumes:** solid round shaft with the same torque all along it; cross-sections stay flat and turn without changing shape; small strains, within the elastic range; uniform material with the same properties in every direction
- **Doesn't apply to:** shafts that aren't round; after yielding
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When a shaft twists, shear stress is zero in the middle and **greatest at the surface**. A slightly thicker shaft is much stiffer, because `J` depends on `R⁴`. Lean adds up the torque from thin rings with an integral.

## Worked example

A shaft has a 0.010 m radius, so `J = π × 0.010⁴ / 2 ≈ 1.57 × 10⁻⁸ m⁴`. With a torque of 50 N·m, the highest stress is `50 × 0.010 / (1.57 × 10⁻⁸) ≈ 3.2 × 10⁷ Pa` (made-up values).

## When it works

Use it for a solid round shaft before it yields. Hollow shafts need a different `J`. Shafts that aren't round need different formulas. Slots and sharp steps increase stress.

## Common mistakes

- Using it for a square shaft.
- Giving the twist in degrees without converting it.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Torsion](../torsion.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md), [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Builds on:** [Hooke's law for shear](../../elasticity/shear_modulus/shear_modulus.md)
- **Related:** [Moment of inertia of a solid disk](../../../classical_mechanics/rotational_motion/disk_moment_of_inertia/disk_moment_of_inertia.md), [Von Mises stress](../../stress/von_mises_stress/von_mises_stress.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/torsion.pdf>: Torsion of round shafts and how the formulas are worked out
<!-- END GENERATED: links -->
