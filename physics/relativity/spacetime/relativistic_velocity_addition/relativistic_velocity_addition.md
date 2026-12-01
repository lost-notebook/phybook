---
tags: [rule, derived]
---

# Relativistic velocity addition

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
u = (u_p + v) / (1 + u_p * v / c_0**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `u` | object's velocity in frame S | `m/s` |
| `u_p` | object's velocity in frame S' | `m/s` |
| `v` | velocity of S' relative to S | `m/s` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `c_0 > 0`; `abs(u_p) <= c_0`; `abs(v) < c_0`
- **Assumes:** all velocities are constant and along one line; object starts at the matching origins; gravity can be ignored
- **Doesn't apply to:** velocities at an angle; strong gravity
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Velocities don't simply add at high speeds. If all speeds start below the speed of light, the result **stays below it too**. Lean uses `u′ = x′/t′`, `u = x/t` and the Lorentz transformation.

## Worked example

Adding `0.60c_0` and `0.60c_0` gives `(0.60 + 0.60) / (1 + 0.60 × 0.60) ≈ 0.88` of the speed of light.

## When it works

Use signs for direction. Velocities at an angle need a different formula. At everyday speeds, ordinary addition is a close approximation.

## Common mistakes

- Adding high speeds in the ordinary way.
- Using it without changes when velocities are at an angle.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Spacetime](../spacetime.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md)
- **Builds on:** [Lorentz transformation](../lorentz_transformation/lorentz_transformation.md)
- **Related:** [Relative velocity](../../../classical_mechanics/motion/relative_velocity/relative_velocity.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-6-relativistic-velocity-transformation>: Adding velocities in relativity
<!-- END GENERATED: links -->
