---
tags: [rule, definition]
---

# Moment of inertia

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
I = sum of m_j * r_j**2 over all particles j
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | moment of inertia about the axis | `kg*m^2` |
| `m_j` | mass of particle j | `kg` |
| `r_j` | distance of particle j from the axis | `m` |

- **Conditions:** `m_j > 0`; `r_j >= 0`
- **Assumes:** rigid object made of particles; fixed axis
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Moment of inertia measures how hard it is to change an object's spin. Mass far from the axis matters most, because the distance is squared.

## Worked example

Two 1.0 kg masses are each 0.50 m from the axis (made-up values). Their moment of inertia is `2 × 1.0 × 0.50² = 0.50 kg·m²`.

## When it works

Use it for separate masses that are small compared with their distance from the axis. Solid objects need an integral or a formula for their shape. The value **depends on the axis**.

## Common mistakes

- Forgetting to square the distance.
- Giving a value without saying which axis it's for.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Used to derive:** [Parallel-axis theorem](../parallel_axis_theorem/parallel_axis_theorem.md), [Rotational kinetic energy](../rotational_kinetic_energy/rotational_kinetic_energy.md)
- **Related:** [Moment of inertia of a solid disk](../disk_moment_of_inertia/disk_moment_of_inertia.md)
- **Objects:** [Bicycle wheel](../../../../objects/bicycle_wheel/bicycle_wheel.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-4-moment-of-inertia-and-rotational-kinetic-energy>: Moment of inertia as a sum over particles
<!-- END GENERATED: links -->
