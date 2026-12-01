---
tags: [result, derived]
---

# Disc brake: braking torque

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
tau = 2 * mu_k * N * r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `tau` | size of the total braking torque | `N*m` |
| `mu_k` | coefficient of kinetic friction | none |
| `N` | force of each pad on the disc | `N` |
| `r` | effective radius where friction acts | `m` |

- **Conditions:** `mu_k >= 0`; `N >= 0`; `r > 0`
- **Assumes:** two pads push equally; disc is turning; friction acts at one effective radius
- **Doesn't apply to:** a stopped disc; designing or approving real brakes
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the braking torque from **both** pads together.

## Worked example

Each pad pushes with 5000 N, with `μ_k = 0.40` and `r = 0.12 m` (made-up values). The torque is `2 × 0.40 × 5000 × 0.12 = 480 N·m`.

## When it works

Use an effective radius that matches the pad's shape and how its pressure is spread. Friction changes with temperature, so real braking torque can drop when the brakes get hot.

## Common mistakes

- Forgetting that there are two pads.
- Adding both pad forces before using a formula that already doubles them.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Brake pad and disc](../../disc_brake.md)
- **Fields:** [Tribology](../../../../fields/field_tribology.md), [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Kinetic friction](../../../../physics/classical_mechanics/friction/kinetic_friction/kinetic_friction.md), [Torque](../../../../physics/classical_mechanics/rotational_motion/torque/torque.md)
- **Situations:** [Brake pad and disc: Braking](../../situations/disc_brake_braking.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-2-friction>: Kinetic friction
- <https://openstax.org/books/university-physics-volume-1/pages/10-6-torque>: Torque from a force
<!-- END GENERATED: links -->
