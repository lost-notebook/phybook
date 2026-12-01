---
tags: [rule, derived]
---

# Parallel-axis theorem

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
I = I_cm + M * d**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | moment of inertia about the new axis | `kg*m^2` |
| `I_cm` | moment of inertia about a parallel axis through the centre of mass | `kg*m^2` |
| `M` | total mass | `kg` |
| `d` | distance between the two axes | `m` |

- **Conditions:** `M > 0`
- **Assumes:** rigid object made of particles; the two axes are parallel; one axis passes through the centre of mass
- **Doesn't apply to:** axes that aren't parallel
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If you know the moment of inertia about an axis through the centre of mass, this gives it about any **parallel** axis. The value is always smallest through the centre of mass.

Lean proves this for any number of particles. Their positions are measured from the centre of mass.

## Worked example

A 2.0 kg disk has `I_cm = 0.010 kg·m²`. About a parallel axis 0.10 m away, `I = 0.010 + 2.0 × 0.10² = 0.030 kg·m²` (made-up values).

## When it works

One of the axes must pass through the centre of mass, and they must be parallel.

## Common mistakes

- Starting from an axis that doesn't pass through the centre of mass.
- Forgetting to square the distance.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Builds on:** [Moment of inertia](../moment_of_inertia/moment_of_inertia.md)
- **Related:** [Centre of mass of two objects](../../momentum/center_of_mass/center_of_mass.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/10-5-calculating-moments-of-inertia>: The parallel-axis theorem
<!-- END GENERATED: links -->
